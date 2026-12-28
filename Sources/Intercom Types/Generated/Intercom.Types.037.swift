public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompanyList: Hashable, Sendable, JSON.Coded {
        public var data: [Intercom.Company]
        public var type: String?
        public var pages: Intercom.PagesLink?
        public var totalCount: Int64?

        public init(data: [Intercom.Company], type: String? = nil, pages: Intercom.PagesLink? = nil, totalCount: Int64? = nil) {
            self.data = data
            self.type = type
            self.pages = pages
            self.totalCount = totalCount
        }
    }
}
