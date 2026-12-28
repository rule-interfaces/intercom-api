public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompanyScroll: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var data: [Intercom.Company]?
        public var pages: JSON?
        public var totalCount: Int64?
        public var scrollParam: String?

        public init(type: String? = nil, data: [Intercom.Company]? = nil, pages: JSON? = nil, totalCount: Int64? = nil, scrollParam: String? = nil) {
            self.type = type
            self.data = data
            self.pages = pages
            self.totalCount = totalCount
            self.scrollParam = scrollParam
        }
    }
}
