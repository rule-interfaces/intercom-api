public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CursorPages: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var page: Int64?
        public var next: Intercom.CursorPages.Next?
        public var perPage: Int64?
        public var totalPages: Int64?

        public init(type: String? = nil, page: Int64? = nil, next: Intercom.CursorPages.Next? = nil, perPage: Int64? = nil, totalPages: Int64? = nil) {
            self.type = type
            self.page = page
            self.next = next
            self.perPage = perPage
            self.totalPages = totalPages
        }
    }
}

extension Intercom.CursorPages {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Next: Hashable, Sendable, JSON.Coded {
        public var page: Int64?
        public var startingAfter: String?

        public init(page: Int64? = nil, startingAfter: String? = nil) {
            self.page = page
            self.startingAfter = startingAfter
        }
    }
}
