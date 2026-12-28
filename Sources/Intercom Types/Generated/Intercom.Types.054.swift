public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactActivityList: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var data: [Intercom.ContactActivity]?
        public var pages: Intercom.ContactActivityList.Pages?

        public init(type: String? = nil, data: [Intercom.ContactActivity]? = nil, pages: Intercom.ContactActivityList.Pages? = nil) {
            self.type = type
            self.data = data
            self.pages = pages
        }
    }
}

extension Intercom.ContactActivityList.Pages {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Next: Hashable, Sendable, JSON.Coded {
        public var startingAfter: String?

        public init(startingAfter: String? = nil) {
            self.startingAfter = startingAfter
        }
    }
}

extension Intercom.ContactActivityList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pages: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var perPage: Int64?
        public var next: Intercom.ContactActivityList.Pages.Next?

        public init(type: String? = nil, perPage: Int64? = nil, next: Intercom.ContactActivityList.Pages.Next? = nil) {
            self.type = type
            self.perPage = perPage
            self.next = next
        }
    }
}
