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
    public struct Visitors: Visitors.Interface, Sendable {
        public protocol Interface {
            var convert: IntercomContracts2.Visitors.Convert { get }
            func get(_ query: IntercomContracts2.Visitors.Request.GetQuery) async throws(Intercom.Failure) -> Intercom.Visitor?
            func update(_ request: IntercomContracts2.Visitors.Request.Update) async throws(Intercom.Failure) -> Intercom.Visitor?
        }
    }
}

extension IntercomContracts2.Visitors: HTTP.Interface {}

extension IntercomContracts2.Visitors.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "visitors"
        HTTP.Query.form(IntercomContracts2.Visitors.Request.GetQuery.self)
    }
}

extension IntercomContracts2.Visitors.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "visitors"
        HTTP.Body.json(IntercomContracts2.Visitors.Request.Update.self)
    }
}

extension IntercomContracts2.Visitors {
    public enum Request {}
}

extension IntercomContracts2.Visitors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var userId: String

        public init(userId: String) {
            self.userId = userId
        }
    }
}

extension IntercomContracts2.Visitors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var userId: String?
        public var name: String?
        public var email: String?
        public var phone: String?
        public var ownerId: Int64?
        public var lastRequestAt: Int64?
        public var lastSeenIp: String?
        public var lastSeenUserAgent: String?
        public var unsubscribedFromEmails: Bool?
        public var languageOverride: String?
        public var avatar: String?
        public var companies: [JSON]?
        public var utmCampaign: String?
        public var utmContent: String?
        public var utmMedium: String?
        public var utmSource: String?
        public var utmTerm: String?
        public var customAttributes: [String: IntercomContracts2.Visitors.Request.Update.CustomAttributes]?

        public init(
            id: String? = nil,
            userId: String? = nil,
            name: String? = nil,
            email: String? = nil,
            phone: String? = nil,
            ownerId: Int64? = nil,
            lastRequestAt: Int64? = nil,
            lastSeenIp: String? = nil,
            lastSeenUserAgent: String? = nil,
            unsubscribedFromEmails: Bool? = nil,
            languageOverride: String? = nil,
            avatar: String? = nil,
            companies: [JSON]? = nil,
            utmCampaign: String? = nil,
            utmContent: String? = nil,
            utmMedium: String? = nil,
            utmSource: String? = nil,
            utmTerm: String? = nil,
            customAttributes: [String: IntercomContracts2.Visitors.Request.Update.CustomAttributes]? = nil
        ) {
            self.id = id
            self.userId = userId
            self.name = name
            self.email = email
            self.phone = phone
            self.ownerId = ownerId
            self.lastRequestAt = lastRequestAt
            self.lastSeenIp = lastSeenIp
            self.lastSeenUserAgent = lastSeenUserAgent
            self.unsubscribedFromEmails = unsubscribedFromEmails
            self.languageOverride = languageOverride
            self.avatar = avatar
            self.companies = companies
            self.utmCampaign = utmCampaign
            self.utmContent = utmContent
            self.utmMedium = utmMedium
            self.utmSource = utmSource
            self.utmTerm = utmTerm
            self.customAttributes = customAttributes
        }
    }
}

extension IntercomContracts2.Visitors.Request.Update.CustomAttributes {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension IntercomContracts2.Visitors.Request.Update {
    public enum CustomAttributes: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}
