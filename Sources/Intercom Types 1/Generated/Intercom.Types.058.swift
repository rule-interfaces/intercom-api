public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OauthConfiguration: Hashable, Sendable, JSON.Coded {
        public var tokenUrl: String
        public var clientId: String
        public var clientSecret: String
        public var scope: String?
        public var audience: String?
        public var requestFormat: Intercom.OauthConfiguration.RequestFormat?

        public init(tokenUrl: String, clientId: String, clientSecret: String, scope: String? = nil, audience: String? = nil, requestFormat: Intercom.OauthConfiguration.RequestFormat? = nil) {
            self.tokenUrl = tokenUrl
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.scope = scope
            self.audience = audience
            self.requestFormat = requestFormat
        }
    }
}

extension Intercom.OauthConfiguration.RequestFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "form_encoded": .formEncoded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .formEncoded: "form_encoded"
        case .other(let value): value
        }
    }
}

extension Intercom.OauthConfiguration {
    public enum RequestFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case formEncoded
        case other(String)
    }
}
