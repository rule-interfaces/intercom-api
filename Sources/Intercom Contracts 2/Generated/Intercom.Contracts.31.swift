public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
import JSON

extension IntercomContracts2.Jobs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(jobId: String) async throws(Intercom.Failure) -> Intercom.Jobs
        }
    }
}

extension IntercomContracts2.Jobs.Status: HTTP.Interface {}

extension IntercomContracts2.Jobs.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "jobs/status"
        \.jobId
    }
}
