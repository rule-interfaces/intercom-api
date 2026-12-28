public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Interface
import JSON

extension IntercomContracts1.Export {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Workflows: Workflows.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Intercom.Failure) -> Intercom.WorkflowExport
        }
    }
}

extension IntercomContracts1.Export.Workflows: HTTP.Interface {}

extension IntercomContracts1.Export.Workflows.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "export/workflows"
        \.id
    }
}
