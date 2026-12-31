import Intercom
import Testing

@Suite struct `Intercom.Token Tests` {}

extension `Intercom.Token Tests` {
    @Test
    func `a token made from text is written as that text`() {
        let text = Swift::String(repeating: "t", count: 8)
        let token = Intercom.Token(text)

        #expect(token.description == "tttttttt")
        #expect(token.rawValue == "tttttttt")
    }
}
