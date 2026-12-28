public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Brand: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var name: String?
        public var isDefault: Bool?
        public var createdAt: Int64?
        public var updatedAt: Int64?
        public var helpCenterId: String?
        public var defaultAddressSettingsId: String?

        public init(
            type: String? = nil,
            id: String? = nil,
            name: String? = nil,
            isDefault: Bool? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil,
            helpCenterId: String? = nil,
            defaultAddressSettingsId: String? = nil
        ) {
            self.type = type
            self.id = id
            self.name = name
            self.isDefault = isDefault
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.helpCenterId = helpCenterId
            self.defaultAddressSettingsId = defaultAddressSettingsId
        }
    }
}
