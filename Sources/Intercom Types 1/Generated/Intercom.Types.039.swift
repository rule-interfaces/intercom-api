public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactBlocked: Hashable, Sendable, JSON.Coded {
        public var blocked: Bool?
        public var type: String?
        public var id: String?
        public var externalId: String?
        public var email: String?

        public init(blocked: Bool? = nil, type: String? = nil, id: String? = nil, externalId: String? = nil, email: String? = nil) {
            self.blocked = blocked
            self.type = type
            self.id = id
            self.externalId = externalId
            self.email = email
        }
    }
}
