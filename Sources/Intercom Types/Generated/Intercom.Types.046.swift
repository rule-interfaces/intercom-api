public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedContactList: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var data: [Intercom.DeletedContact]?
        public var totalCount: Int64?
        public var pages: Intercom.DeletedContactList.Pages?

        public init(type: String? = nil, data: [Intercom.DeletedContact]? = nil, totalCount: Int64? = nil, pages: Intercom.DeletedContactList.Pages? = nil) {
            self.type = type
            self.data = data
            self.totalCount = totalCount
            self.pages = pages
        }
    }
}

extension Intercom.DeletedContactList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pages: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var page: Int64?
        public var perPage: Int64?
        public var totalPages: Int64?

        public init(type: String? = nil, page: Int64? = nil, perPage: Int64? = nil, totalPages: Int64? = nil) {
            self.type = type
            self.page = page
            self.perPage = perPage
            self.totalPages = totalPages
        }
    }
}
