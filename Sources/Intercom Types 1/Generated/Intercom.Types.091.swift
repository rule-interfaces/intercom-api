public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSetting: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var email: String?
        public var verified: Bool?
        public var domain: String?
        public var brandId: String?
        public var forwardingEnabled: Bool?
        public var forwardedEmailLastReceivedAt: Int64?
        public var createdAt: Int64?
        public var updatedAt: Int64?

        public init(
            type: String? = nil,
            id: String? = nil,
            email: String? = nil,
            verified: Bool? = nil,
            domain: String? = nil,
            brandId: String? = nil,
            forwardingEnabled: Bool? = nil,
            forwardedEmailLastReceivedAt: Int64? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil
        ) {
            self.type = type
            self.id = id
            self.email = email
            self.verified = verified
            self.domain = domain
            self.brandId = brandId
            self.forwardingEnabled = forwardingEnabled
            self.forwardedEmailLastReceivedAt = forwardedEmailLastReceivedAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
