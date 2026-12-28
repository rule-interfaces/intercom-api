public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts2.FinVoice {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Register: Register.Interface, Sendable {
        public protocol Interface {
            func create(_ request: IntercomContracts2.FinVoice.Register.Request.Create) async throws(Intercom.Failure) -> Intercom.AiCallResponse
        }
    }
}

extension IntercomContracts2.FinVoice.Register: HTTP.Interface {}

extension IntercomContracts2.FinVoice.Register.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "fin_voice/register"
        HTTP.Body.json(IntercomContracts2.FinVoice.Register.Request.Create.self)
    }
}

extension IntercomContracts2.FinVoice.Register {
    public enum Request {}
}

extension IntercomContracts2.FinVoice.Register.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var phoneNumber: String
        public var callId: String
        public var source: IntercomContracts2.FinVoice.Register.Request.Create.Source?
        public var vendorInternalId: String?
        public var data: IntercomContracts2.FinVoice.Register.Request.Create.Data?

        public init(
            phoneNumber: String,
            callId: String,
            source: IntercomContracts2.FinVoice.Register.Request.Create.Source? = nil,
            vendorInternalId: String? = nil,
            data: IntercomContracts2.FinVoice.Register.Request.Create.Data? = nil
        ) {
            self.phoneNumber = phoneNumber
            self.callId = callId
            self.source = source
            self.vendorInternalId = vendorInternalId
            self.data = data
        }
    }
}

extension IntercomContracts2.FinVoice.Register.Request.Create.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "five9": .five9
            case "zoom_phone": .zoomPhone
            case "nice_cxone": .niceCxone
            case "dialpad": .dialpad
            case "generic": .generic
            case "aws_connect": .awsConnect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .five9: "five9"
        case .zoomPhone: "zoom_phone"
        case .niceCxone: "nice_cxone"
        case .dialpad: "dialpad"
        case .generic: "generic"
        case .awsConnect: "aws_connect"
        case .other(let value): value
        }
    }
}

extension IntercomContracts2.FinVoice.Register.Request.Create.Data {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension IntercomContracts2.FinVoice.Register.Request.Create {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case five9
        case zoomPhone
        case niceCxone
        case dialpad
        case generic
        case awsConnect
        case other(String)
    }
}

extension IntercomContracts2.FinVoice.Register.Request.Create {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case text(String)
        case other(JSON)
    }
}
