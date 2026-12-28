public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Interface
import JSON

extension IntercomContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Admins: Admins.Interface, Sendable {
        public protocol Interface {
            var away: IntercomContracts1.Admins.Away { get }
            var activityLogs: IntercomContracts1.Admins.ActivityLogs { get }
            var activityLogEventTypes: IntercomContracts1.Admins.ActivityLogEventTypes { get }
            var findByEmail: IntercomContracts1.Admins.FindByEmail { get }
            var remove: IntercomContracts1.Admins.Remove { get }
            func get(_ query: IntercomContracts1.Admins.Request.GetQuery) async throws(Intercom.Failure) -> Intercom.AdminList
            func get(adminId: Int64) async throws(Intercom.Failure) -> Intercom.Admin?
        }
    }
}

extension IntercomContracts1.Admins: HTTP.Interface {}

extension IntercomContracts1.Admins.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admins"
        HTTP.Query.form(IntercomContracts1.Admins.Request.GetQuery.self)
    }
}

extension IntercomContracts1.Admins.GetAdminId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("admins/activity_log_event_types", "admins/activity_logs", "admins/find_by_email")
        "admins"
        \.adminId
    }
}

extension IntercomContracts1.Admins {
    public enum Request {}
}

extension IntercomContracts1.Admins.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var displayAvatar: Bool?

        public init(displayAvatar: Bool? = nil) {
            self.displayAvatar = displayAvatar
        }
    }
}
