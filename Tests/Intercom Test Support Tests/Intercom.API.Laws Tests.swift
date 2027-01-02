import Byte
import Intercom
import Intercom_Test_Support
import Testing

@Suite struct `Intercom.API.Laws Tests` {}

extension `Intercom.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Intercom.API.Call = .me(.get(.init()))
        let api = Intercom.API(sending: { request in
            guard request.target.reference == "/me" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: [Byte](utf8: #"{"type":"admin","id":"1"}"#))
        })

        #expect(try Intercom.API.router.request(for: call).target.reference == "/me")
        #expect(try Intercom.API.Laws.reads(call))
        #expect(try await Intercom.Path(api).me.get()?.id == "1")
    }
}
