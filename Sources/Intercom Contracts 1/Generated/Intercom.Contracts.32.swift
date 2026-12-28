public import HTTP
public import HTTP_Router_Interface
public import Interface

extension IntercomContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Export: Export.Interface, Sendable {
        public protocol Interface {
            var reportingData: IntercomContracts1.Export.ReportingData { get }
            var content: IntercomContracts1.Export.Content { get }
            var cancel: IntercomContracts1.Export.Cancel { get }
            var workflows: IntercomContracts1.Export.Workflows { get }
        }
    }
}

extension IntercomContracts1.Export: HTTP.Interface {}
