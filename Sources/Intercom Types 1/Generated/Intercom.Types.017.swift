public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HelpCenterRedirect: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var fromUrl: String?
        public var locale: String?
        public var helpCenterId: String?
        public var targetType: Intercom.HelpCenterRedirect.TargetType?
        public var targetId: String?
        public var createdAt: Int64?
        public var updatedAt: Int64?

        public init(
            id: String? = nil,
            type: String? = nil,
            fromUrl: String? = nil,
            locale: String? = nil,
            helpCenterId: String? = nil,
            targetType: Intercom.HelpCenterRedirect.TargetType? = nil,
            targetId: String? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil
        ) {
            self.id = id
            self.type = type
            self.fromUrl = fromUrl
            self.locale = locale
            self.helpCenterId = helpCenterId
            self.targetType = targetType
            self.targetId = targetId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Intercom.HelpCenterRedirect.TargetType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "article": .article
            case "collection": .collection
            case "help_center": .helpCenter
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .article: "article"
        case .collection: "collection"
        case .helpCenter: "help_center"
        case .other(let value): value
        }
    }
}

extension Intercom.HelpCenterRedirect {
    public enum TargetType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case article
        case collection
        case helpCenter
        case other(String)
    }
}
