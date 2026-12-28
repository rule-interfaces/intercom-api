public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkedObjectList: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var totalCount: Int64?
        public var hasMore: Bool?
        public var data: [Intercom.LinkedObject]?

        public init(type: String? = nil, totalCount: Int64? = nil, hasMore: Bool? = nil, data: [Intercom.LinkedObject]? = nil) {
            self.type = type
            self.totalCount = totalCount
            self.hasMore = hasMore
            self.data = data
        }
    }
}
