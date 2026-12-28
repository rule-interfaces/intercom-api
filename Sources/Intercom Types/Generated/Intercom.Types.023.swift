public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HelpCenterRedirectList: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var pages: Intercom.PagesLink?
        public var totalCount: Int64?
        public var data: [Intercom.HelpCenterRedirect]?

        public init(type: String? = nil, pages: Intercom.PagesLink? = nil, totalCount: Int64? = nil, data: [Intercom.HelpCenterRedirect]? = nil) {
            self.type = type
            self.pages = pages
            self.totalCount = totalCount
            self.data = data
        }
    }
}
