#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Intercom
    import Intercom_HTTP_Client
    import Testing

    extension Allocations {
        @Test
        func `Origin of a region`() {
            // The address is a URI, which is built from its text.
            Self.record("Intercom.origin(of:)", expected: 2) {
                Benchmark.consume(Intercom.origin(of: .europe))
            }
        }

        @Test
        func `Client with the token`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let origin = IETF.RFC.`3986`.URI(unchecked: "https://api.intercom.io")
            let token: Intercom.Token = "token"
            // The client holds a closure for each step (origin, version, Accept, token) and the text of each field.
            Self.record("Intercom.client(at:token:over:)", expected: 19) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Intercom.client(at: origin, token: token, over: network))
                } catch {}
            }
        }
    }
#endif
