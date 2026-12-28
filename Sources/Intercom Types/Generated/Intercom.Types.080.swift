public import Coder
public import IETF_RFC_3339
public import Intercom_Types_1
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommerceProductEventProduct: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var title: String
        public var url: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        public var descriptionHtml: String?
        public var featuredImageUrl: String?
        public var imageUrls: [String]?
        public var priceMin: Double?
        public var priceMax: Double?
        public var currency: String?
        public var inStock: Bool?
        public var tags: [String]?
        public var collections: [Intercom.EcommerceProductEventProduct.Collections]?
        public var categoryPath: Intercom.EcommerceProductEventProduct.CategoryPath?
        public var availableOptions: [Intercom.EcommerceProductEventProduct.AvailableOptions]?
        public var variants: [Intercom.EcommerceCatalogVariant]?
        public var additionalData: JSON?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            title: String,
            url: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            descriptionHtml: String? = nil,
            featuredImageUrl: String? = nil,
            imageUrls: [String]? = nil,
            priceMin: Double? = nil,
            priceMax: Double? = nil,
            currency: String? = nil,
            inStock: Bool? = nil,
            tags: [String]? = nil,
            collections: [Intercom.EcommerceProductEventProduct.Collections]? = nil,
            categoryPath: Intercom.EcommerceProductEventProduct.CategoryPath? = nil,
            availableOptions: [Intercom.EcommerceProductEventProduct.AvailableOptions]? = nil,
            variants: [Intercom.EcommerceCatalogVariant]? = nil,
            additionalData: JSON? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.title = title
            self.url = url
            self.updatedAt = updatedAt
            self.description = description
            self.descriptionHtml = descriptionHtml
            self.featuredImageUrl = featuredImageUrl
            self.imageUrls = imageUrls
            self.priceMin = priceMin
            self.priceMax = priceMax
            self.currency = currency
            self.inStock = inStock
            self.tags = tags
            self.collections = collections
            self.categoryPath = categoryPath
            self.availableOptions = availableOptions
            self.variants = variants
            self.additionalData = additionalData
            self.createdAt = createdAt
        }
    }
}

extension Intercom.EcommerceProductEventProduct.Collections {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try Intercom.EcommerceProductEventProduct.Collections.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try Intercom.EcommerceProductEventProduct.Collections.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Intercom.EcommerceProductEventProduct.Collections {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var title: String?

        public init(title: String? = nil) {
            self.title = title
        }
    }
}

extension Intercom.EcommerceProductEventProduct.CategoryPath {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Intercom.EcommerceProductEventProduct {
    public enum Collections: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(Intercom.EcommerceProductEventProduct.Collections.Object)
        case other(JSON)
    }
}

extension Intercom.EcommerceProductEventProduct {
    public enum CategoryPath: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension Intercom.EcommerceProductEventProduct {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AvailableOptions: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var values: [String]?

        public init(name: String? = nil, values: [String]? = nil) {
            self.name = name
            self.values = values
        }
    }
}
