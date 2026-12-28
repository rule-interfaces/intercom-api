public import HTTP
public import HTTP_Router_Interface
public import Interface

extension IntercomContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jobs: Jobs.Interface, Sendable {
        public protocol Interface {
            var status: IntercomContracts2.Jobs.Status { get }
        }
    }
}

extension IntercomContracts2.Jobs: HTTP.Interface {}
