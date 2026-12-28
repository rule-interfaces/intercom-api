public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommerceCatalogVariant: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var title: String?
        public var price: Double?
        public var compareAtPrice: Double?
        public var inStock: Bool?
        public var url: String?
        public var imageUrl: String?
        public var selectedOptions: [Intercom.EcommerceCatalogVariant.SelectedOptions]?
        public var sku: String?

        public init(
            id: String? = nil,
            title: String? = nil,
            price: Double? = nil,
            compareAtPrice: Double? = nil,
            inStock: Bool? = nil,
            url: String? = nil,
            imageUrl: String? = nil,
            selectedOptions: [Intercom.EcommerceCatalogVariant.SelectedOptions]? = nil,
            sku: String? = nil
        ) {
            self.id = id
            self.title = title
            self.price = price
            self.compareAtPrice = compareAtPrice
            self.inStock = inStock
            self.url = url
            self.imageUrl = imageUrl
            self.selectedOptions = selectedOptions
            self.sku = sku
        }
    }
}

extension Intercom.EcommerceCatalogVariant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelectedOptions: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var value: String?

        public init(name: String? = nil, value: String? = nil) {
            self.name = name
            self.value = value
        }
    }
}
