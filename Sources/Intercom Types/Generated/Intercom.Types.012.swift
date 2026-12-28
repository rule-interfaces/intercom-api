public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalPage: Hashable, Sendable, JSON.Coded {
        public let type: Intercom.ExternalPage.TypeValue
        public var id: String
        public var title: String
        public var html: String
        public var aiAgentAvailability: Bool
        public var aiCopilotAvailability: Bool
        public var locale: String
        public var sourceId: Int64
        public var externalId: String
        public var createdAt: Int64
        public var updatedAt: Int64
        public var lastIngestedAt: Int64
        public var url: String?
        public var aiSalesAgentAvailability: Bool?
        public var finAvailability: Bool?
        public var audienceIds: [Int64]?
        public var tags: Intercom.Tags?

        public init(
            id: String,
            title: String,
            html: String,
            aiAgentAvailability: Bool,
            aiCopilotAvailability: Bool,
            locale: String,
            sourceId: Int64,
            externalId: String,
            createdAt: Int64,
            updatedAt: Int64,
            lastIngestedAt: Int64,
            url: String? = nil,
            aiSalesAgentAvailability: Bool? = nil,
            finAvailability: Bool? = nil,
            audienceIds: [Int64]? = nil,
            tags: Intercom.Tags? = nil
        ) {
            self.id = id
            self.title = title
            self.html = html
            self.aiAgentAvailability = aiAgentAvailability
            self.aiCopilotAvailability = aiCopilotAvailability
            self.locale = locale
            self.sourceId = sourceId
            self.externalId = externalId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.lastIngestedAt = lastIngestedAt
            self.url = url
            self.aiSalesAgentAvailability = aiSalesAgentAvailability
            self.finAvailability = finAvailability
            self.audienceIds = audienceIds
            self.tags = tags
            self.type = .externalPage
        }

        private init(
            type: Intercom.ExternalPage.TypeValue,
            id: String,
            title: String,
            html: String,
            aiAgentAvailability: Bool,
            aiCopilotAvailability: Bool,
            locale: String,
            sourceId: Int64,
            externalId: String,
            createdAt: Int64,
            updatedAt: Int64,
            lastIngestedAt: Int64,
            url: String?,
            aiSalesAgentAvailability: Bool?,
            finAvailability: Bool?,
            audienceIds: [Int64]?,
            tags: Intercom.Tags?
        ) {
            self.type = type
            self.id = id
            self.title = title
            self.html = html
            self.aiAgentAvailability = aiAgentAvailability
            self.aiCopilotAvailability = aiCopilotAvailability
            self.locale = locale
            self.sourceId = sourceId
            self.externalId = externalId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.lastIngestedAt = lastIngestedAt
            self.url = url
            self.aiSalesAgentAvailability = aiSalesAgentAvailability
            self.finAvailability = finAvailability
            self.audienceIds = audienceIds
            self.tags = tags
        }
    }
}

extension Intercom.ExternalPage.TypeValue {
    public var description: String { rawValue }
}

extension Intercom.ExternalPage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case externalPage = "external_page"
    }
}
