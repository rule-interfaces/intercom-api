public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts2.Content {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BulkActions: BulkActions.Interface, Sendable {
        public protocol Interface {
            func create(_ request: IntercomContracts2.Content.BulkActions.Request.Create) async throws(Intercom.Failure) -> Intercom.ContentBulkActionResponse
        }
    }
}

extension IntercomContracts2.Content.BulkActions: HTTP.Interface {}

extension IntercomContracts2.Content.BulkActions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "content/bulk_actions"
        HTTP.Body.json(IntercomContracts2.Content.BulkActions.Request.Create.self)
    }
}

extension IntercomContracts2.Content.BulkActions {
    public enum Request {}
}

extension IntercomContracts2.Content.BulkActions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var action: IntercomContracts2.Content.BulkActions.Request.Create.Action
        public var contentIds: [IntercomContracts2.Content.BulkActions.Request.Create.ContentIds]
        public var availability: IntercomContracts2.Content.BulkActions.Request.Create.Availability?
        public var audience: IntercomContracts2.Content.BulkActions.Request.Create.Audience?
        public var tags: IntercomContracts2.Content.BulkActions.Request.Create.Tags?

        public init(
            action: IntercomContracts2.Content.BulkActions.Request.Create.Action,
            contentIds: [IntercomContracts2.Content.BulkActions.Request.Create.ContentIds],
            availability: IntercomContracts2.Content.BulkActions.Request.Create.Availability? = nil,
            audience: IntercomContracts2.Content.BulkActions.Request.Create.Audience? = nil,
            tags: IntercomContracts2.Content.BulkActions.Request.Create.Tags? = nil
        ) {
            self.action = action
            self.contentIds = contentIds
            self.availability = availability
            self.audience = audience
            self.tags = tags
        }
    }
}

extension IntercomContracts2.Content.BulkActions.Request.Create.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "publish": .publish
            case "unpublish": .unpublish
            case "delete": .delete
            case "set_availability": .setAvailability
            case "set_audience": .setAudience
            case "update_tags": .updateTags
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .publish: "publish"
        case .unpublish: "unpublish"
        case .delete: "delete"
        case .setAvailability: "set_availability"
        case .setAudience: "set_audience"
        case .updateTags: "update_tags"
        case .other(let value): value
        }
    }
}

extension IntercomContracts2.Content.BulkActions.Request.Create.ContentIds.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "article": .article
            case "article_content": .articleContent
            case "content_snippet": .contentSnippet
            case "external_content": .externalContent
            case "file_source_content": .fileSourceContent
            case "internal_article": .internalArticle
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .article: "article"
        case .articleContent: "article_content"
        case .contentSnippet: "content_snippet"
        case .externalContent: "external_content"
        case .fileSourceContent: "file_source_content"
        case .internalArticle: "internal_article"
        case .other(let value): value
        }
    }
}

extension IntercomContracts2.Content.BulkActions.Request.Create.ContentIds {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case article
        case articleContent
        case contentSnippet
        case externalContent
        case fileSourceContent
        case internalArticle
        case other(String)
    }
}

extension IntercomContracts2.Content.BulkActions.Request.Create {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case publish
        case unpublish
        case delete
        case setAvailability
        case setAudience
        case updateTags
        case other(String)
    }
}

extension IntercomContracts2.Content.BulkActions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentIds: Hashable, Sendable, JSON.Coded {
        public var type: IntercomContracts2.Content.BulkActions.Request.Create.ContentIds.TypeValue
        public var id: String

        public init(type: IntercomContracts2.Content.BulkActions.Request.Create.ContentIds.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}

extension IntercomContracts2.Content.BulkActions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Availability: Hashable, Sendable, JSON.Coded {
        public var aiAgent: Bool?
        public var copilot: Bool?
        public var salesAgent: Bool?

        public init(aiAgent: Bool? = nil, copilot: Bool? = nil, salesAgent: Bool? = nil) {
            self.aiAgent = aiAgent
            self.copilot = copilot
            self.salesAgent = salesAgent
        }
    }
}

extension IntercomContracts2.Content.BulkActions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Audience: Hashable, Sendable, JSON.Coded {
        public var addSegmentIds: [Int64]?
        public var removeSegmentIds: [Int64]?
        public var removeAll: Bool?

        public init(addSegmentIds: [Int64]? = nil, removeSegmentIds: [Int64]? = nil, removeAll: Bool? = nil) {
            self.addSegmentIds = addSegmentIds
            self.removeSegmentIds = removeSegmentIds
            self.removeAll = removeAll
        }
    }
}

extension IntercomContracts2.Content.BulkActions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tags: Hashable, Sendable, JSON.Coded {
        public var addTagIds: [Int64]?
        public var removeTagIds: [Int64]?

        public init(addTagIds: [Int64]? = nil, removeTagIds: [Int64]? = nil) {
            self.addTagIds = addTagIds
            self.removeTagIds = removeTagIds
        }
    }
}
