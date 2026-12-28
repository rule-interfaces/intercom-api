public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthToken: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var name: String?
        public var description: String?
        public var tokenType: String?
        public var requestHeaderKey: String?
        public var tokenPrefix: String?
        public var domain: String?
        public var createdAt: Int64?
        public var updatedAt: Int64?

        public init(
            type: String? = nil,
            id: String? = nil,
            name: String? = nil,
            description: String? = nil,
            tokenType: String? = nil,
            requestHeaderKey: String? = nil,
            tokenPrefix: String? = nil,
            domain: String? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil
        ) {
            self.type = type
            self.id = id
            self.name = name
            self.description = description
            self.tokenType = tokenType
            self.requestHeaderKey = requestHeaderKey
            self.tokenPrefix = tokenPrefix
            self.domain = domain
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
