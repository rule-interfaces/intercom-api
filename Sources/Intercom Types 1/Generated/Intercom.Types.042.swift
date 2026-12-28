public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DynamicContentVariationRequest: Hashable, Sendable, JSON.Coded {
        public var locale: String
        public var brandId: String?
        public var textContent: String?
        public var body: String?
        public var intentionallyEmpty: Bool?

        public init(locale: String, brandId: String? = nil, textContent: String? = nil, body: String? = nil, intentionallyEmpty: Bool? = nil) {
            self.locale = locale
            self.brandId = brandId
            self.textContent = textContent
            self.body = body
            self.intentionallyEmpty = intentionallyEmpty
        }
    }
}
