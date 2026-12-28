public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MergeHistoryList: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var data: [Intercom.MergeHistoryItem]?
        public var nextCursor: String?
        public var hasMore: Bool?

        public init(type: String? = nil, data: [Intercom.MergeHistoryItem]? = nil, nextCursor: String? = nil, hasMore: Bool? = nil) {
            self.type = type
            self.data = data
            self.nextCursor = nextCursor
            self.hasMore = hasMore
        }
    }
}
