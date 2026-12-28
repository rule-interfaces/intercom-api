public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomObjectInstanceNotFound: Hashable, Sendable, JSON.Coded {
        public var found: Bool
        public var id: String?
        public var externalId: String?
        public var type: String?
        public var customAttributes: JSON?
        public var externalCreatedAt: Int64?
        public var externalUpdatedAt: Int64?
        public var createdAt: Int64?
        public var updatedAt: Int64?

        public init(
            found: Bool,
            id: String? = nil,
            externalId: String? = nil,
            type: String? = nil,
            customAttributes: JSON? = nil,
            externalCreatedAt: Int64? = nil,
            externalUpdatedAt: Int64? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil
        ) {
            self.found = found
            self.id = id
            self.externalId = externalId
            self.type = type
            self.customAttributes = customAttributes
            self.externalCreatedAt = externalCreatedAt
            self.externalUpdatedAt = externalUpdatedAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
