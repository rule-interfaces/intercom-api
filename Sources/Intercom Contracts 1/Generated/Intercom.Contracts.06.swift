public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
import JSON

extension IntercomContracts1.Admins {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ActivityLogEventTypes: ActivityLogEventTypes.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Intercom.Failure) -> Intercom.ActivityLogEventTypeList
        }
    }
}

extension IntercomContracts1.Admins.ActivityLogEventTypes: HTTP.Interface {}

extension IntercomContracts1.Admins.ActivityLogEventTypes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admins/activity_log_event_types"
    }
}
