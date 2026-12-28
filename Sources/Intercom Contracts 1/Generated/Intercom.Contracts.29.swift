public import HTTP
public import HTTP_Router_Interface
public import Interface

extension IntercomContracts1.Export {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            var data: IntercomContracts1.Export.Content.Data { get }
        }
    }
}

extension IntercomContracts1.Export.Content: HTTP.Interface {}
