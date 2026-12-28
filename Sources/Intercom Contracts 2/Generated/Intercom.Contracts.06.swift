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

extension IntercomContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DynamicContents: DynamicContents.Interface, Sendable {
        public protocol Interface {
            func list(_ query: IntercomContracts2.DynamicContents.Request.ListQuery) async throws(Intercom.Failure) -> Intercom.DynamicContentList
            func create(_ request: IntercomContracts2.DynamicContents.Request.Create) async throws(Intercom.Failure) -> Intercom.DynamicContent
            func get(id: String) async throws(Intercom.Failure) -> Intercom.DynamicContent
            func update(id: String, _ request: IntercomContracts2.DynamicContents.Request.Update) async throws(Intercom.Failure) -> Intercom.DynamicContent
            func delete(id: String) async throws(Intercom.Failure)
        }
    }
}

extension IntercomContracts2.DynamicContents: HTTP.Interface {}

extension IntercomContracts2.DynamicContents.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "dynamic_contents"
        HTTP.Query.form(IntercomContracts2.DynamicContents.Request.ListQuery.self)
    }
}

extension IntercomContracts2.DynamicContents.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "dynamic_contents"
        HTTP.Body.json(IntercomContracts2.DynamicContents.Request.Create.self)
    }
}

extension IntercomContracts2.DynamicContents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "dynamic_contents"
        \.id
    }
}

extension IntercomContracts2.DynamicContents.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "dynamic_contents"
        \.id
        HTTP.Body.json(IntercomContracts2.DynamicContents.Request.Update.self)
    }
}

extension IntercomContracts2.DynamicContents.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "dynamic_contents"
        \.id
    }
}

extension IntercomContracts2.DynamicContents {
    public enum Request {}
}

extension IntercomContracts2.DynamicContents.Request {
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

extension IntercomContracts2.DynamicContents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var contentType: IntercomContracts2.DynamicContents.Request.Create.ContentType
        public var defaultLocale: String
        public var variations: [Intercom.DynamicContentVariationRequest]

        public init(name: String, contentType: IntercomContracts2.DynamicContents.Request.Create.ContentType, defaultLocale: String, variations: [Intercom.DynamicContentVariationRequest]) {
            self.name = name
            self.contentType = contentType
            self.defaultLocale = defaultLocale
            self.variations = variations
        }
    }
}

extension IntercomContracts2.DynamicContents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var defaultLocale: String?
        public var variations: [Intercom.DynamicContentVariationRequest]?

        public init(name: String? = nil, defaultLocale: String? = nil, variations: [Intercom.DynamicContentVariationRequest]? = nil) {
            self.name = name
            self.defaultLocale = defaultLocale
            self.variations = variations
        }
    }
}

extension IntercomContracts2.DynamicContents.Request.Create.ContentType {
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

extension IntercomContracts2.DynamicContents.Request.Create {
    public enum ContentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inline
        case block
        case other(String)
    }
}
