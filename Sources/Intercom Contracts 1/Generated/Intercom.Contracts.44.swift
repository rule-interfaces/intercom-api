public import HTTP
public import HTTP_Router_Interface
public import Interface

extension IntercomContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fin: Fin.Interface, Sendable {
        public protocol Interface {
            var start: IntercomContracts1.Fin.Start { get }
            var reply: IntercomContracts1.Fin.Reply { get }
            var csat: IntercomContracts1.Fin.Csat { get }
            var capabilities: IntercomContracts1.Fin.Capabilities { get }
            var ask: IntercomContracts1.Fin.Ask { get }
            var procedures: IntercomContracts1.Fin.Procedures { get }
            var escalate: IntercomContracts1.Fin.Escalate { get }
        }
    }
}

extension IntercomContracts1.Fin: HTTP.Interface {}
