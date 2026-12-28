public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DynamicContentVariation: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var locale: String?
        public var brandId: String?
        public var textContent: String?
        public var jsonBlocks: [JSON]?
        public var intentionallyEmpty: Bool?
        public var createdAt: Int64?
        public var updatedAt: Int64?

        public init(
            type: String? = nil,
            id: String? = nil,
            locale: String? = nil,
            brandId: String? = nil,
            textContent: String? = nil,
            jsonBlocks: [JSON]? = nil,
            intentionallyEmpty: Bool? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil
        ) {
            self.type = type
            self.id = id
            self.locale = locale
            self.brandId = brandId
            self.textContent = textContent
            self.jsonBlocks = jsonBlocks
            self.intentionallyEmpty = intentionallyEmpty
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
