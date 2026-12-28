public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactAttachedCompanies: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var data: [Intercom.Company]?
        public var totalCount: Int64?
        public var pages: Intercom.PagesLink?

        public init(type: String? = nil, data: [Intercom.Company]? = nil, totalCount: Int64? = nil, pages: Intercom.PagesLink? = nil) {
            self.type = type
            self.data = data
            self.totalCount = totalCount
            self.pages = pages
        }
    }
}
