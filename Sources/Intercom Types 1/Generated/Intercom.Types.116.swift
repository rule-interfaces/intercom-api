public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedConversationItem: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var metricsRetained: Bool?
        public var deletedAt: Int64?

        public init(type: String? = nil, id: String? = nil, metricsRetained: Bool? = nil, deletedAt: Int64? = nil) {
            self.type = type
            self.id = id
            self.metricsRetained = metricsRetained
            self.deletedAt = deletedAt
        }
    }
}
