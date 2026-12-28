public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Collection: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var workspaceId: String?
        public var name: String?
        public var description: String?
        public var createdAt: Int64?
        public var updatedAt: Int64?
        public var url: String?
        public var icon: String?
        public var order: Int64?
        public var defaultLocale: String?
        public var translatedContent: Intercom.GroupTranslatedContent?
        public var parentId: String?
        public var helpCenterId: Int64?

        @inline(never)
        public init(
            type: String? = nil,
            id: String? = nil,
            workspaceId: String? = nil,
            name: String? = nil,
            description: String? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil,
            url: String? = nil,
            icon: String? = nil,
            order: Int64? = nil,
            defaultLocale: String? = nil,
            translatedContent: Intercom.GroupTranslatedContent? = nil,
            parentId: String? = nil,
            helpCenterId: Int64? = nil
        ) {
            self.type = type
            self.id = id
            self.workspaceId = workspaceId
            self.name = name
            self.description = description
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.url = url
            self.icon = icon
            self.order = order
            self.defaultLocale = defaultLocale
            self.translatedContent = translatedContent
            self.parentId = parentId
            self.helpCenterId = helpCenterId
        }
    }
}
