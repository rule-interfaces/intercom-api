public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts1.Ai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ContentImportSources: ContentImportSources.Interface, Sendable {
        public protocol Interface {
            func list(_ query: IntercomContracts1.Ai.ContentImportSources.Request.ListQuery) async throws(Intercom.Failure) -> Intercom.ContentImportSourcesList
            func create(_ request: IntercomContracts1.Ai.ContentImportSources.Request.Create) async throws(Intercom.Failure) -> Intercom.ContentImportSource
            func get(sourceId: String) async throws(Intercom.Failure) -> Intercom.ContentImportSource
            func update(sourceId: String, _ request: IntercomContracts1.Ai.ContentImportSources.Request.Update) async throws(Intercom.Failure) -> Intercom.ContentImportSource
            func delete(sourceId: String) async throws(Intercom.Failure)
        }
    }
}

extension IntercomContracts1.Ai.ContentImportSources: HTTP.Interface {}

extension IntercomContracts1.Ai.ContentImportSources.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "ai/content_import_sources"
        HTTP.Query.form(IntercomContracts1.Ai.ContentImportSources.Request.ListQuery.self)
    }
}

extension IntercomContracts1.Ai.ContentImportSources.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "ai/content_import_sources"
        HTTP.Body.json(IntercomContracts1.Ai.ContentImportSources.Request.Create.self)
    }
}

extension IntercomContracts1.Ai.ContentImportSources.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "ai/content_import_sources"
        \.sourceId
    }
}

extension IntercomContracts1.Ai.ContentImportSources.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "ai/content_import_sources"
        \.sourceId
        HTTP.Body.json(IntercomContracts1.Ai.ContentImportSources.Request.Update.self)
    }
}

extension IntercomContracts1.Ai.ContentImportSources.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "ai/content_import_sources"
        \.sourceId
    }
}

extension IntercomContracts1.Ai.ContentImportSources {
    public enum Request {}
}

extension IntercomContracts1.Ai.ContentImportSources.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension IntercomContracts1.Ai.ContentImportSources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let syncBehavior: IntercomContracts1.Ai.ContentImportSources.Request.Create.SyncBehavior
        public var url: String
        public var status: IntercomContracts1.Ai.ContentImportSources.Request.Create.Status?
        public var audienceIds: IntercomContracts1.Ai.ContentImportSources.Request.Create.AudienceIds?

        public init(
            url: String,
            status: IntercomContracts1.Ai.ContentImportSources.Request.Create.Status? = nil,
            audienceIds: IntercomContracts1.Ai.ContentImportSources.Request.Create.AudienceIds? = nil
        ) {
            self.url = url
            self.status = status
            self.audienceIds = audienceIds
            self.syncBehavior = .api
        }

        private init(
            syncBehavior: IntercomContracts1.Ai.ContentImportSources.Request.Create.SyncBehavior,
            url: String,
            status: IntercomContracts1.Ai.ContentImportSources.Request.Create.Status?,
            audienceIds: IntercomContracts1.Ai.ContentImportSources.Request.Create.AudienceIds?
        ) {
            self.syncBehavior = syncBehavior
            self.url = url
            self.status = status
            self.audienceIds = audienceIds
        }
    }
}

extension IntercomContracts1.Ai.ContentImportSources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var syncBehavior: IntercomContracts1.Ai.ContentImportSources.Request.Update.SyncBehavior
        public var url: String
        public var status: IntercomContracts1.Ai.ContentImportSources.Request.Update.Status?
        public var audienceIds: IntercomContracts1.Ai.ContentImportSources.Request.Update.AudienceIds?
        public var applyAudienceToExistingContent: Bool?

        public init(
            syncBehavior: IntercomContracts1.Ai.ContentImportSources.Request.Update.SyncBehavior,
            url: String,
            status: IntercomContracts1.Ai.ContentImportSources.Request.Update.Status? = nil,
            audienceIds: IntercomContracts1.Ai.ContentImportSources.Request.Update.AudienceIds? = nil,
            applyAudienceToExistingContent: Bool? = nil
        ) {
            self.syncBehavior = syncBehavior
            self.url = url
            self.status = status
            self.audienceIds = audienceIds
            self.applyAudienceToExistingContent = applyAudienceToExistingContent
        }
    }
}

extension IntercomContracts1.Ai.ContentImportSources.Request.Create.SyncBehavior {
    public var description: String { rawValue }
}

extension IntercomContracts1.Ai.ContentImportSources.Request.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "deactivated": .deactivated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .deactivated: "deactivated"
        case .other(let value): value
        }
    }
}

extension IntercomContracts1.Ai.ContentImportSources.Request.Create.AudienceIds {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Int64.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .list(let value): try JSON.Array(Int64.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension IntercomContracts1.Ai.ContentImportSources.Request.Create {
    public enum SyncBehavior: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case api
    }
}

extension IntercomContracts1.Ai.ContentImportSources.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case deactivated
        case other(String)
    }
}

extension IntercomContracts1.Ai.ContentImportSources.Request.Create {
    public enum AudienceIds: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case list([Int64])
        case other(JSON)
    }
}

extension IntercomContracts1.Ai.ContentImportSources.Request.Update.SyncBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "automatic": .automatic
            case "manual": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .automatic: "automatic"
        case .manual: "manual"
        case .other(let value): value
        }
    }
}

extension IntercomContracts1.Ai.ContentImportSources.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "deactivated": .deactivated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .deactivated: "deactivated"
        case .other(let value): value
        }
    }
}

extension IntercomContracts1.Ai.ContentImportSources.Request.Update.AudienceIds {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Int64.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .list(let value): try JSON.Array(Int64.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension IntercomContracts1.Ai.ContentImportSources.Request.Update {
    public enum SyncBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case automatic
        case manual
        case other(String)
    }
}

extension IntercomContracts1.Ai.ContentImportSources.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case deactivated
        case other(String)
    }
}

extension IntercomContracts1.Ai.ContentImportSources.Request.Update {
    public enum AudienceIds: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case list([Int64])
        case other(JSON)
    }
}
