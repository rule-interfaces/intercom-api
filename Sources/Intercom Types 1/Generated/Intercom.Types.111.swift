public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationFirstContactReply: Hashable, Sendable, JSON.Coded {
        public var createdAt: Int64?
        public var type: String?
        public var url: String?

        public init(createdAt: Int64? = nil, type: String? = nil, url: String? = nil) {
            self.createdAt = createdAt
            self.type = type
            self.url = url
        }
    }
}
