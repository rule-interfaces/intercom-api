public import HTTP
public import HTTP_Router_Interface
public import Interface

extension IntercomContracts2.Messages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Whatsapp: Whatsapp.Interface, Sendable {
        public protocol Interface {
            var status: IntercomContracts2.Messages.Whatsapp.Status { get }
        }
    }
}

extension IntercomContracts2.Messages.Whatsapp: HTTP.Interface {}
