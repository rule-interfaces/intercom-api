public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompanyAttachedContacts: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var data: [Intercom.Contact]?
        public var totalCount: Int64?
        public var pages: Intercom.CursorPages?

        public init(type: String? = nil, data: [Intercom.Contact]? = nil, totalCount: Int64? = nil, pages: Intercom.CursorPages? = nil) {
            self.type = type
            self.data = data
            self.totalCount = totalCount
            self.pages = pages
        }
    }
}
