#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_9110
    import Intercom
    import Intercom_HTTP_Client
    import Synchronization
    import Testing

    @Suite struct `Intercom Tests` {}

    extension `Intercom Tests` {
        private static func sent(
            to region: Intercom.Region,
            _ call: (Intercom.Path) async throws -> Void
        ) async throws -> HTTP.Router.Request {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: #"{"type":"conversation","id":"123"}"#.utf8.map(Byte.init(bitPattern:)))
            }
            let client = try Intercom.client(at: Intercom.origin(of: region), token: "token", over: network)
            do {
                try await call(Intercom.Path(Intercom.API(over: client)))
            } catch {}
            return try #require(asked.withLock { $0.first })
        }

        @Test
        func `the client sends a whole request to the region, with the token and the version`() async throws {
            let request = try await Self.sent(to: .europe) { intercom in
                _ = try await intercom.conversation("123").reply(
                    .adminReplyConversationRequest(.init(messageType: .comment, adminId: "3156780", body: "Hello"))
                )
            }

            #expect(request.method == .post)
            #expect(request.target.reference == "https://api.eu.intercom.io/conversations/123/reply")
            #expect(request.headers[Intercom.Version.field].map(\.text) == ["2.19"])
            #expect(request.headers[.authorization].map(\.text) == ["Bearer token"])
            #expect(request.headers[.accept].map(\.text) == ["application/json"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(
                Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
                    == #"{"message_type":"comment","type":"admin","admin_id":"3156780","body":"Hello"}"#
            )
        }

        @Test
        func `a download asks for bytes`() async throws {
            let request = try await Self.sent(to: .unitedStates) { intercom in
                _ = try await intercom.download.content.data("job1").get()
            }

            #expect(request.target.reference == "https://api.intercom.io/download/content/data/job1")
            #expect(request.headers[.accept].map(\.text) == ["application/octet-stream"])
        }
    }
#endif
