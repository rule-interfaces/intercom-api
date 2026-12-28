public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct App: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var idCode: String?
        public var name: String?
        public var region: String?
        public var timezone: String?
        public var createdAt: Int64?
        public var identityVerification: Bool?
        public var secure: Bool?

        public init(
            type: String? = nil,
            idCode: String? = nil,
            name: String? = nil,
            region: String? = nil,
            timezone: String? = nil,
            createdAt: Int64? = nil,
            identityVerification: Bool? = nil,
            secure: Bool? = nil
        ) {
            self.type = type
            self.idCode = idCode
            self.name = name
            self.region = region
            self.timezone = timezone
            self.createdAt = createdAt
            self.identityVerification = identityVerification
            self.secure = secure
        }
    }
}
