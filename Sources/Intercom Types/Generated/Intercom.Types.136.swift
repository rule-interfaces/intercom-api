public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentSourcesList: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var totalCount: Int64?
        public var contentSources: [Intercom.ContentSource]?

        public init(type: String? = nil, totalCount: Int64? = nil, contentSources: [Intercom.ContentSource]? = nil) {
            self.type = type
            self.totalCount = totalCount
            self.contentSources = contentSources
        }
    }
}
