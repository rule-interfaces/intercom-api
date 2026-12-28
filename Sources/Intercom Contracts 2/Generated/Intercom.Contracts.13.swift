public import HTTP
public import HTTP_Router_Interface
public import Interface

extension IntercomContracts2.Conversations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stream: Stream.Interface, Sendable {
        public protocol Interface {
            var token: IntercomContracts2.Conversations.Stream.Token { get }
        }
    }
}

extension IntercomContracts2.Conversations.Stream: HTTP.Interface {}
