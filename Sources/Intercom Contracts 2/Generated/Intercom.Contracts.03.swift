public import HTTP
public import HTTP_Router_Interface
public import Interface

extension IntercomContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            var bulkActions: IntercomContracts2.Content.BulkActions { get }
            var search: IntercomContracts2.Content.Search { get }
        }
    }
}

extension IntercomContracts2.Content: HTTP.Interface {}
