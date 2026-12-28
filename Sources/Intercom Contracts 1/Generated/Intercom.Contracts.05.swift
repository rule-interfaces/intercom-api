public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Interface
import JSON

extension IntercomContracts1.Admins {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ActivityLogs: ActivityLogs.Interface, Sendable {
        public protocol Interface {
            var search: IntercomContracts1.Admins.ActivityLogs.Search { get }
            func get(_ query: IntercomContracts1.Admins.ActivityLogs.Request.GetQuery) async throws(Intercom.Failure) -> Intercom.ActivityLogList
        }
    }
}

extension IntercomContracts1.Admins.ActivityLogs: HTTP.Interface {}

extension IntercomContracts1.Admins.ActivityLogs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admins/activity_logs"
        HTTP.Query.form(IntercomContracts1.Admins.ActivityLogs.Request.GetQuery.self)
    }
}

extension IntercomContracts1.Admins.ActivityLogs {
    public enum Request {}
}

extension IntercomContracts1.Admins.ActivityLogs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var createdAtAfter: String?
        public var createdAtBefore: String?
        public var page: Int64?
        public var perPage: Int64?

        public init(createdAtAfter: String? = nil, createdAtBefore: String? = nil, page: Int64? = nil, perPage: Int64? = nil) {
            self.createdAtAfter = createdAtAfter
            self.createdAtBefore = createdAtBefore
            self.page = page
            self.perPage = perPage
        }
    }
}
