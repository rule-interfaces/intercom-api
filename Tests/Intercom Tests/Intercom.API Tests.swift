import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Intercom
import Intercom_Test_Support
import JSON
import Testing

@Suite struct `Intercom.API Tests` {}

extension `Intercom.API Tests` {
    static func json(_ text: Swift.String) throws -> JSON {
        let bytes = text.utf8.map(Byte.init(bitPattern:))
        return try JSON.coder.parse(bytes.span)
    }

    static func members(_ json: JSON) -> [Swift.String: JSON] {
        Dictionary(uniqueKeysWithValues: (json.object ?? []).map { ($0.key, $0.value) })
    }

    static func answering(_ status: IETF.RFC.`9110`.Status, _ body: Swift.String) -> Intercom.Path {
        Intercom.Path(Intercom.API(sending: { _ in HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:))) }))
    }

    @Test(arguments: [
        #"{"message_type":"comment","type":"user","intercom_user_id":"6762f1571bb69f9f2193bbbb","body":"Thanks again :)"}"#,
        #"{"message_type":"note","type":"admin","admin_id":"991267696","body":"<html></html>"}"#,
        #"{"message_type":"quick_reply","type":"admin","admin_id":"991267698","reply_options":[{"text":"Yes","uuid":"a5e1c524-5ddd-4c3e-9328-6bca5d6e3edb"}]}"#,
        #"{"message_type":"quick_reply","type":"user","intercom_user_id":"6762f1621bb69f9f2193bbbe","reply_options":[{"text":"Yes","uuid":"a5e1c524-5ddd-4c3e-9328-6bca5d6e3edb"}]}"#,
    ])
    func `the examples of a reply to a conversation are read and written back`(example: Swift.String) throws {
        let reply = try Intercom.ReplyConversationRequest.coder.parse(json: Self.json(example))

        #expect(try Self.members(Intercom.ReplyConversationRequest.coder.json(reply)) == Self.members(Self.json(example)))
    }

    @Test
    func `a reply of an admin is told from a reply of a contact`() throws {
        let reply = try Intercom.ReplyConversationRequest.coder.parse(json: Self.json(#"{"message_type":"note","type":"admin","admin_id":"1"}"#))

        guard case .adminReplyConversationRequest = reply else {
            Issue.record("read as another kind of reply")
            return
        }
    }

    @Test
    func `a request that takes a tag from a company is not read as one that gives it`() async throws {
        let example = #"{"name":"test","companies":[{"untag":true,"company_id":"6"}]}"#
        let request = try Intercom.API.Tags.Request.CreateBody.coder.parse(json: Self.json(example))

        #expect(try Self.members(Intercom.API.Tags.Request.CreateBody.coder.json(request)) == Self.members(Self.json(example)))
    }

    @Test
    func `the example of a search for contacts is read and written back`() throws {
        let example =
            #"{"query":{"operator":"AND","value":[{"field":"created_at","operator":">","value":"1306054154"}]},"sort":{"field":"created_at","order":"ascending"},"pagination":{"per_page":5}}"#
        let request = try Intercom.API.Contacts.Search.Request.Create.coder.parse(json: Self.json(example))

        #expect(try Self.members(Intercom.API.Contacts.Search.Request.Create.coder.json(request)) == Self.members(Self.json(example)))
    }

    @Test(
        arguments: [
            (#"{"type":"company","id":"5"}"#, "company"),
            (#"{"type":"list","data":[{"type":"company","id":"5"}]}"#, "list"),
            (#"{"type":"user.list","users":[]}"#, "users"),
        ] as [(Swift.String, Swift.String)]
    )
    func `a reply about companies is read as the kind it is`(body: Swift.String, kind: Swift.String) async throws {
        let reply = try await Self.answering(.ok, body).companies.get()

        switch reply {
        case .company: #expect(kind == "company")
        case .companyList: #expect(kind == "list")
        case .companyUserList: #expect(kind == "users")
        case .other: Issue.record("read as none of the kinds")
        }
    }

    @Test(
        arguments: [
            (Intercom.API.Call.me(.get(.init())), "/me"),
            (Intercom.API.Call.admins(.findByEmail(.get(.init(.init(email: "a@example.com"))))), "/admins/find_by_email?email=a@example.com"),
            (Intercom.API.Call.conversations(.get(.init(conversationId: "123", .init()))), "/conversations/123"),
        ] as [(Intercom.API.Call, Swift.String)]
    )
    func `calls with similar addresses are each read back`(call: Intercom.API.Call, reference: Swift.String) throws {
        #expect(try Intercom.API.router.request(for: call).target.reference == reference)
        #expect(try Intercom.API.Laws.reads(call))
    }

    @Test(
        arguments: [
            (#"{"type":"error.list","request_id":"r1","errors":[{"code":"unauthorized","message":"Access Token Invalid"}]}"#, "unauthorized", "Access Token Invalid", "r1"),
            ("Bad Gateway", nil, nil, nil),
        ] as [(Swift.String, Swift.String?, Swift.String?, Swift.String?)]
    )
    func `a refusal gives Intercom's code, words and request`(body: Swift.String, code: Swift.String?, reason: Swift.String?, request: Swift.String?) async {
        let intercom = Self.answering(.unauthorized, body)

        await #expect(throws: Intercom.Failure.refused(.unauthorized, code: code, reason: reason, request: request)) {
            _ = try await intercom.me.get()
        }
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let failure = Intercom.Failure.refused(.badRequest, code: "parameter_invalid", reason: "no email", request: "r2")
        var response = HTTP.Router.Response(status: .ok)
        try Intercom.Failure.refusal.serialize(failure, into: &response)

        #expect(try Intercom.Failure.refusal.parse(&response) == failure)
    }
}
