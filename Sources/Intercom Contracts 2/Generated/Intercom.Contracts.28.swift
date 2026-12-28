public import HTTP
public import HTTP_Router_Interface
public import Interface

extension IntercomContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ecommerce: Ecommerce.Interface, Sendable {
        public protocol Interface {
            var connectors: IntercomContracts2.Ecommerce.Connectors { get }
        }
    }
}

extension IntercomContracts2.Ecommerce: HTTP.Interface {}
