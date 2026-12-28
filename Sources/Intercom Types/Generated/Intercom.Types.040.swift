public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompanyUserList: Hashable, Sendable, JSON.Coded {
        public var users: [JSON]
        public var type: String?
        public var pages: Intercom.PagesLink?
        public var totalCount: Int64?
        public var limited: Bool?

        public init(users: [JSON], type: String? = nil, pages: Intercom.PagesLink? = nil, totalCount: Int64? = nil, limited: Bool? = nil) {
            self.users = users
            self.type = type
            self.pages = pages
            self.totalCount = totalCount
            self.limited = limited
        }
    }
}
