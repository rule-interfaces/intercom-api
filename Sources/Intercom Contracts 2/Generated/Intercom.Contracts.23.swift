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
    public struct AuthTokens: AuthTokens.Interface, Sendable {
        public protocol Interface {
            func get(_ query: IntercomContracts2.AuthTokens.Request.GetQuery) async throws(Intercom.Failure) -> Intercom.AuthTokenList
            func create(_ request: IntercomContracts2.AuthTokens.Request.Create) async throws(Intercom.Failure) -> Intercom.AuthToken
            func get(id: String) async throws(Intercom.Failure) -> Intercom.AuthToken
            func update(id: String, _ request: IntercomContracts2.AuthTokens.Request.Update) async throws(Intercom.Failure) -> Intercom.AuthToken
        }
    }
}

extension IntercomContracts2.AuthTokens: HTTP.Interface {}

extension IntercomContracts2.AuthTokens.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "auth_tokens"
        HTTP.Query.form(IntercomContracts2.AuthTokens.Request.GetQuery.self)
    }
}

extension IntercomContracts2.AuthTokens.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth_tokens"
        HTTP.Body.json(IntercomContracts2.AuthTokens.Request.Create.self)
    }
}

extension IntercomContracts2.AuthTokens.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "auth_tokens"
        \.id
    }
}

extension IntercomContracts2.AuthTokens.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "auth_tokens"
        \.id
        HTTP.Body.json(IntercomContracts2.AuthTokens.Request.Update.self)
    }
}

extension IntercomContracts2.AuthTokens {
    public enum Request {}
}

extension IntercomContracts2.AuthTokens.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var startingAfter: String?

        public init(perPage: Int64? = nil, startingAfter: String? = nil) {
            self.perPage = perPage
            self.startingAfter = startingAfter
        }
    }
}

extension IntercomContracts2.AuthTokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var tokenType: IntercomContracts2.AuthTokens.Request.Create.TokenType?
        public var tokenValue: String?
        public var requestHeaderKey: String?
        public var tokenPrefix: String?
        public var description: String?
        public var oauthConfiguration: Intercom.OauthConfiguration?

        public init(
            name: String,
            tokenType: IntercomContracts2.AuthTokens.Request.Create.TokenType? = nil,
            tokenValue: String? = nil,
            requestHeaderKey: String? = nil,
            tokenPrefix: String? = nil,
            description: String? = nil,
            oauthConfiguration: Intercom.OauthConfiguration? = nil
        ) {
            self.name = name
            self.tokenType = tokenType
            self.tokenValue = tokenValue
            self.requestHeaderKey = requestHeaderKey
            self.tokenPrefix = tokenPrefix
            self.description = description
            self.oauthConfiguration = oauthConfiguration
        }
    }
}

extension IntercomContracts2.AuthTokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var requestHeaderKey: String?
        public var tokenPrefix: String?
        public var description: String?

        public init(name: String? = nil, requestHeaderKey: String? = nil, tokenPrefix: String? = nil, description: String? = nil) {
            self.name = name
            self.requestHeaderKey = requestHeaderKey
            self.tokenPrefix = tokenPrefix
            self.description = description
        }
    }
}

extension IntercomContracts2.AuthTokens.Request.Create.TokenType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "oauth": .oauth
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .oauth: "oauth"
        case .other(let value): value
        }
    }
}

extension IntercomContracts2.AuthTokens.Request.Create {
    public enum TokenType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case oauth
        case other(String)
    }
}
