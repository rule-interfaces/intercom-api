public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivityLogList: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var pages: Intercom.PagesLink?
        public var activityLogs: [Intercom.ActivityLog?]?

        public init(type: String? = nil, pages: Intercom.PagesLink? = nil, activityLogs: [Intercom.ActivityLog?]? = nil) {
            self.type = type
            self.pages = pages
            self.activityLogs = activityLogs
        }
    }
}
