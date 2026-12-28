public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Newsfeed: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var id: String?
        public var type: String?
        public var createdAt: Int64?
        public var updatedAt: Int64?

        public init(name: String, id: String? = nil, type: String? = nil, createdAt: Int64? = nil, updatedAt: Int64? = nil) {
            self.name = name
            self.id = id
            self.type = type
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
