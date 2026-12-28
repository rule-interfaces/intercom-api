public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataConnectorExecutionResultList: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var data: [Intercom.DataConnectorExecutionResult]?
        public var pages: Intercom.DataConnectorExecutionResultList.Pages?

        public init(type: String? = nil, data: [Intercom.DataConnectorExecutionResult]? = nil, pages: Intercom.DataConnectorExecutionResultList.Pages? = nil) {
            self.type = type
            self.data = data
            self.pages = pages
        }
    }
}

extension Intercom.DataConnectorExecutionResultList.Pages {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Next: Hashable, Sendable, JSON.Coded {
        public var startingAfter: String?

        public init(startingAfter: String? = nil) {
            self.startingAfter = startingAfter
        }
    }
}

extension Intercom.DataConnectorExecutionResultList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pages: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var perPage: Int64?
        public var next: Intercom.DataConnectorExecutionResultList.Pages.Next?

        public init(type: String? = nil, perPage: Int64? = nil, next: Intercom.DataConnectorExecutionResultList.Pages.Next? = nil) {
            self.type = type
            self.perPage = perPage
            self.next = next
        }
    }
}
