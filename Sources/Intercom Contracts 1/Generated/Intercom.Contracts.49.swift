public import HTTP
public import HTTP_Router_Interface
public import Interface

extension IntercomContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct HelpCenter: HelpCenter.Interface, Sendable {
        public protocol Interface {
            var helpCenters: IntercomContracts1.HelpCenter.HelpCenters { get }
            var collections: IntercomContracts1.HelpCenter.Collections { get }
        }
    }
}

extension IntercomContracts1.HelpCenter: HTTP.Interface {}
