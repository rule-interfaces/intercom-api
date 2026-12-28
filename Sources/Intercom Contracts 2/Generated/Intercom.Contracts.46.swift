public import HTTP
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
    public struct PhoneCallRedirects: PhoneCallRedirects.Interface, Sendable {
        public protocol Interface {
            func create(_ request: IntercomContracts2.PhoneCallRedirects.Request.Create) async throws(Intercom.Failure) -> Intercom.PhoneSwitch?
        }
    }
}

extension IntercomContracts2.PhoneCallRedirects: HTTP.Interface {}

extension IntercomContracts2.PhoneCallRedirects.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "phone_call_redirects"
        HTTP.Body.json(IntercomContracts2.PhoneCallRedirects.Request.Create.self)
    }
}

extension IntercomContracts2.PhoneCallRedirects {
    public enum Request {}
}

extension IntercomContracts2.PhoneCallRedirects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var phone: String
        public var customAttributes: [String: IntercomContracts2.PhoneCallRedirects.Request.Create.CustomAttributes]?
        public var body: String?
        public var sendNotification: Bool?
        public var userInputPhone: String?
        public var country: String?

        public init(
            phone: String,
            customAttributes: [String: IntercomContracts2.PhoneCallRedirects.Request.Create.CustomAttributes]? = nil,
            body: String? = nil,
            sendNotification: Bool? = nil,
            userInputPhone: String? = nil,
            country: String? = nil
        ) {
            self.phone = phone
            self.customAttributes = customAttributes
            self.body = body
            self.sendNotification = sendNotification
            self.userInputPhone = userInputPhone
            self.country = country
        }
    }
}

extension IntercomContracts2.PhoneCallRedirects.Request.Create.CustomAttributes {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension IntercomContracts2.PhoneCallRedirects.Request.Create {
    public enum CustomAttributes: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}
