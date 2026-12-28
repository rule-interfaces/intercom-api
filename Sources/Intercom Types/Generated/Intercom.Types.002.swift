public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MacroList: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var data: [Intercom.Macro?]?
        public var pages: Intercom.MacroList.Pages?

        public init(type: String? = nil, data: [Intercom.Macro?]? = nil, pages: Intercom.MacroList.Pages? = nil) {
            self.type = type
            self.data = data
            self.pages = pages
        }
    }
}

extension Intercom.MacroList.Pages {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Next: Hashable, Sendable, JSON.Coded {
        public var startingAfter: String?

        public init(startingAfter: String? = nil) {
            self.startingAfter = startingAfter
        }
    }
}

extension Intercom.MacroList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pages: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var perPage: Int64?
        public var next: Intercom.MacroList.Pages.Next?

        public init(type: String? = nil, perPage: Int64? = nil, next: Intercom.MacroList.Pages.Next? = nil) {
            self.type = type
            self.perPage = perPage
            self.next = next
        }
    }
}
