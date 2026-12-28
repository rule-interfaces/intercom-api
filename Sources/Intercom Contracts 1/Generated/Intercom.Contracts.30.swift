public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
import JSON

extension IntercomContracts1.Export {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cancel: Cancel.Interface, Sendable {
        public protocol Interface {
            func create(jobIdentifier: String) async throws(Intercom.Failure) -> Intercom.DataExport
        }
    }
}

extension IntercomContracts1.Export.Cancel: HTTP.Interface {}

extension IntercomContracts1.Export.Cancel.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "export/cancel"
        \.jobIdentifier
    }
}
