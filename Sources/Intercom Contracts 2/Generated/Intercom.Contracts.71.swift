public import HTTP
public import HTTP_Router_Interface
public import Interface

extension IntercomContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FinVoice: FinVoice.Interface, Sendable {
        public protocol Interface {
            var register: IntercomContracts2.FinVoice.Register { get }
            var collect: IntercomContracts2.FinVoice.Collect { get }
            var externalId: IntercomContracts2.FinVoice.ExternalId { get }
            var phoneNumber: IntercomContracts2.FinVoice.PhoneNumber { get }
            var conversation: IntercomContracts2.FinVoice.Conversation { get }
        }
    }
}

extension IntercomContracts2.FinVoice: HTTP.Interface {}
