public import HTTP
public import HTTP_Router_Interface
public import Interface

extension IntercomContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Download: Download.Interface, Sendable {
        public protocol Interface {
            var reportingData: IntercomContracts1.Download.ReportingData { get }
            var content: IntercomContracts1.Download.Content { get }
        }
    }
}

extension IntercomContracts1.Download: HTTP.Interface {}
