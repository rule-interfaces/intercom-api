public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DynamicContent: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var name: String?
        public var key: String?
        public var contentType: Intercom.DynamicContent.ContentType?
        public var defaultLocale: String?
        public var variations: [Intercom.DynamicContentVariation]?
        public var createdAt: Int64?
        public var updatedAt: Int64?

        public init(
            type: String? = nil,
            id: String? = nil,
            name: String? = nil,
            key: String? = nil,
            contentType: Intercom.DynamicContent.ContentType? = nil,
            defaultLocale: String? = nil,
            variations: [Intercom.DynamicContentVariation]? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil
        ) {
            self.type = type
            self.id = id
            self.name = name
            self.key = key
            self.contentType = contentType
            self.defaultLocale = defaultLocale
            self.variations = variations
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Intercom.DynamicContent.ContentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inline": .inline
            case "block": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inline: "inline"
        case .block: "block"
        case .other(let value): value
        }
    }
}

extension Intercom.DynamicContent {
    public enum ContentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inline
        case block
        case other(String)
    }
}
