public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Interface
import JSON

extension IntercomContracts2.Content {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func list(_ query: IntercomContracts2.Content.Search.Request.ListQuery) async throws(Intercom.Failure) -> Intercom.ContentSearchResponse
        }
    }
}

extension IntercomContracts2.Content.Search: HTTP.Interface {}

extension IntercomContracts2.Content.Search.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "content/search"
        HTTP.Query.form(IntercomContracts2.Content.Search.Request.ListQuery.self)
    }
}

extension IntercomContracts2.Content.Search {
    public enum Request {}
}

extension IntercomContracts2.Content.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var query: String?
        public var page: Int64?
        public var perPage: Int64?
        public var states: Intercom.Joined<IntercomContracts2.Content.Search.Request.ListQuery.States>?
        public var locales: Intercom.Joined<String>?
        public var tagIds: Intercom.Joined<Int64>?
        public var tagOperator: IntercomContracts2.Content.Search.Request.ListQuery.TagOperator?
        public var anyTagIds: Intercom.Joined<Int64>?
        public var folderIds: Intercom.Joined<Int64>?
        public var folderEntityType: String?
        public var contentTypes: Intercom.Joined<IntercomContracts2.Content.Search.Request.ListQuery.ContentTypes>?
        public var copilotState: IntercomContracts2.Content.Search.Request.ListQuery.CopilotState?
        public var finServiceState: IntercomContracts2.Content.Search.Request.ListQuery.FinServiceState?
        public var finSalesState: IntercomContracts2.Content.Search.Request.ListQuery.FinSalesState?
        public var createdByIds: Intercom.Joined<Int64>?
        public var lastUpdatedByIds: Intercom.Joined<Int64>?
        public var createdAtAfter: Int64?
        public var createdAtBefore: Int64?
        public var updatedAtAfter: Int64?
        public var updatedAtBefore: Int64?

        public init(
            query: String? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            states: Intercom.Joined<IntercomContracts2.Content.Search.Request.ListQuery.States>? = nil,
            locales: Intercom.Joined<String>? = nil,
            tagIds: Intercom.Joined<Int64>? = nil,
            tagOperator: IntercomContracts2.Content.Search.Request.ListQuery.TagOperator? = nil,
            anyTagIds: Intercom.Joined<Int64>? = nil,
            folderIds: Intercom.Joined<Int64>? = nil,
            folderEntityType: String? = nil,
            contentTypes: Intercom.Joined<IntercomContracts2.Content.Search.Request.ListQuery.ContentTypes>? = nil,
            copilotState: IntercomContracts2.Content.Search.Request.ListQuery.CopilotState? = nil,
            finServiceState: IntercomContracts2.Content.Search.Request.ListQuery.FinServiceState? = nil,
            finSalesState: IntercomContracts2.Content.Search.Request.ListQuery.FinSalesState? = nil,
            createdByIds: Intercom.Joined<Int64>? = nil,
            lastUpdatedByIds: Intercom.Joined<Int64>? = nil,
            createdAtAfter: Int64? = nil,
            createdAtBefore: Int64? = nil,
            updatedAtAfter: Int64? = nil,
            updatedAtBefore: Int64? = nil
        ) {
            self.query = query
            self.page = page
            self.perPage = perPage
            self.states = states
            self.locales = locales
            self.tagIds = tagIds
            self.tagOperator = tagOperator
            self.anyTagIds = anyTagIds
            self.folderIds = folderIds
            self.folderEntityType = folderEntityType
            self.contentTypes = contentTypes
            self.copilotState = copilotState
            self.finServiceState = finServiceState
            self.finSalesState = finSalesState
            self.createdByIds = createdByIds
            self.lastUpdatedByIds = lastUpdatedByIds
            self.createdAtAfter = createdAtAfter
            self.createdAtBefore = createdAtBefore
            self.updatedAtAfter = updatedAtAfter
            self.updatedAtBefore = updatedAtBefore
        }
    }
}

extension IntercomContracts2.Content.Search.Request.ListQuery.States {
    public var description: String { rawValue }
}

extension IntercomContracts2.Content.Search.Request.ListQuery.TagOperator {
    public var description: String { rawValue }
}

extension IntercomContracts2.Content.Search.Request.ListQuery.ContentTypes {
    public var description: String { rawValue }
}

extension IntercomContracts2.Content.Search.Request.ListQuery.CopilotState {
    public var description: String { rawValue }
}

extension IntercomContracts2.Content.Search.Request.ListQuery.FinServiceState {
    public var description: String { rawValue }
}

extension IntercomContracts2.Content.Search.Request.ListQuery.FinSalesState {
    public var description: String { rawValue }
}

extension IntercomContracts2.Content.Search.Request.ListQuery {
    public enum States: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case published
        case draft
    }
}

extension IntercomContracts2.Content.Search.Request.ListQuery {
    public enum TagOperator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `in` = "IN"
        case nin = "NIN"
    }
}

extension IntercomContracts2.Content.Search.Request.ListQuery {
    public enum ContentTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case snippet
        case externalContent = "external_content"
        case fileSourceContent = "file_source_content"
        case internalArticle = "internal_article"
        case article
    }
}

extension IntercomContracts2.Content.Search.Request.ListQuery {
    public enum CopilotState: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case on
        case off
    }
}

extension IntercomContracts2.Content.Search.Request.ListQuery {
    public enum FinServiceState: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case on
        case off
    }
}

extension IntercomContracts2.Content.Search.Request.ListQuery {
    public enum FinSalesState: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case on
        case off
    }
}
