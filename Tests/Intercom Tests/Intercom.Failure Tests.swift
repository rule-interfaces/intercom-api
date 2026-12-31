import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Intercom
import Testing

#if HTTPClient
    import HTTP_Client
    import HTTP_Client_Interface
#endif

@Suite struct `Intercom.Failure Tests` {}

extension `Intercom.Failure Tests` {
    @Test
    func `a reply that cannot be read fails as unreadable`() async {
        let api = Intercom.API(sending: { _ in
            HTTP.Router.Response(status: .ok, headers: [], content: "Bad Gateway".utf8.map(Byte.init(bitPattern:)))
        })

        await #expect(throws: Intercom.Failure.unreadable) {
            _ = try await Intercom.Path(api).me.get()
        }
    }

    #if HTTPClient
        @Test
        func `a call that reaches no server fails as unreachable`() async {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in throw .unreachable }

            await #expect(throws: Intercom.Failure.unreachable) {
                _ = try await Intercom.Path(Intercom.API(over: network)).me.get()
            }
        }
    #endif
}
