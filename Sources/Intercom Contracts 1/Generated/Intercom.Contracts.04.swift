public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts1.Admins.ActivityLogs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func create(_ request: IntercomContracts1.Admins.ActivityLogs.Search.Request.Create) async throws(Intercom.Failure) -> Intercom.ActivityLogList
        }
    }
}

extension IntercomContracts1.Admins.ActivityLogs.Search: HTTP.Interface {}

extension IntercomContracts1.Admins.ActivityLogs.Search.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admins/activity_logs/search"
        HTTP.Body.json(IntercomContracts1.Admins.ActivityLogs.Search.Request.Create.self)
    }
}

extension IntercomContracts1.Admins.ActivityLogs.Search {
    public enum Request {}
}

extension IntercomContracts1.Admins.ActivityLogs.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var createdAtAfter: Int64?
        public var createdAtBefore: Int64?
        public var eventTypes: [String]?
        public var page: Int64?
        public var perPage: Int64?

        public init(createdAtAfter: Int64? = nil, createdAtBefore: Int64? = nil, eventTypes: [String]? = nil, page: Int64? = nil, perPage: Int64? = nil) {
            self.createdAtAfter = createdAtAfter
            self.createdAtBefore = createdAtBefore
            self.eventTypes = eventTypes
            self.page = page
            self.perPage = perPage
        }
    }
}
