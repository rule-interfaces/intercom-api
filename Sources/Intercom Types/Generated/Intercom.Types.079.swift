public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataConnectorList: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var data: [Intercom.DataConnector]?
        public var pages: Intercom.DataConnectorList.Pages?

        public init(type: String? = nil, data: [Intercom.DataConnector]? = nil, pages: Intercom.DataConnectorList.Pages? = nil) {
            self.type = type
            self.data = data
            self.pages = pages
        }
    }
}

extension Intercom.DataConnectorList.Pages {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Next: Hashable, Sendable, JSON.Coded {
        public var startingAfter: String?

        public init(startingAfter: String? = nil) {
            self.startingAfter = startingAfter
        }
    }
}

extension Intercom.DataConnectorList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pages: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var perPage: Int64?
        public var next: Intercom.DataConnectorList.Pages.Next?

        public init(type: String? = nil, perPage: Int64? = nil, next: Intercom.DataConnectorList.Pages.Next? = nil) {
            self.type = type
            self.perPage = perPage
            self.next = next
        }
    }
}
