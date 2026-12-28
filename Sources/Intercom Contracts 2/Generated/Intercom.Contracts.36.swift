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
    public struct Messages: Messages.Interface, Sendable {
        public protocol Interface {
            var whatsapp: IntercomContracts2.Messages.Whatsapp { get }
            var status: IntercomContracts2.Messages.Status { get }
            func create(_ request: IntercomContracts2.Messages.Request.Create) async throws(Intercom.Failure) -> Intercom.Message
        }
    }
}

extension IntercomContracts2.Messages: HTTP.Interface {}

extension IntercomContracts2.Messages.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "messages"
        HTTP.Body.json(IntercomContracts2.Messages.Request.Create.self)
    }
}

extension IntercomContracts2.Messages {
    public enum Request {}
}

extension IntercomContracts2.Messages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var messageType: IntercomContracts2.Messages.Request.Create.MessageType?
        public var subject: String?
        public var body: String?
        public var template: String?
        public var from: IntercomContracts2.Messages.Request.Create.From?
        public var to: IntercomContracts2.Messages.Request.Create.To?
        public var cc: IntercomContracts2.Messages.Request.Create.Cc?
        public var bcc: IntercomContracts2.Messages.Request.Create.Bcc?
        public var createdAt: Int64?
        public var createConversationWithoutContactReply: Bool?
        public var components: [JSON]?
        public var locale: String?
        public var brandId: String?

        public init(
            messageType: IntercomContracts2.Messages.Request.Create.MessageType? = nil,
            subject: String? = nil,
            body: String? = nil,
            template: String? = nil,
            from: IntercomContracts2.Messages.Request.Create.From? = nil,
            to: IntercomContracts2.Messages.Request.Create.To? = nil,
            cc: IntercomContracts2.Messages.Request.Create.Cc? = nil,
            bcc: IntercomContracts2.Messages.Request.Create.Bcc? = nil,
            createdAt: Int64? = nil,
            createConversationWithoutContactReply: Bool? = nil,
            components: [JSON]? = nil,
            locale: String? = nil,
            brandId: String? = nil
        ) {
            self.messageType = messageType
            self.subject = subject
            self.body = body
            self.template = template
            self.from = from
            self.to = to
            self.cc = cc
            self.bcc = bcc
            self.createdAt = createdAt
            self.createConversationWithoutContactReply = createConversationWithoutContactReply
            self.components = components
            self.locale = locale
            self.brandId = brandId
        }
    }
}

extension IntercomContracts2.Messages.Request.Create.MessageType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_app": .inApp
            case "inapp": .inapp
            case "email": .email
            case "whatsapp": .whatsapp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inApp: "in_app"
        case .inapp: "inapp"
        case .email: "email"
        case .whatsapp: "whatsapp"
        case .other(let value): value
        }
    }
}

extension IntercomContracts2.Messages.Request.Create.From.TypeValue {
    public var description: String { rawValue }
}

extension IntercomContracts2.Messages.Request.Create.From {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case admin
    }
}

extension IntercomContracts2.Messages.Request.Create.To {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Intercom.has(json, ["type", "id"]) { return .recipient(try Intercom.Recipient.coder.parse(json: json)) }
                if json.isObject && Intercom.has(json, ["phone"]) { return .whatsAppRecipient(try IntercomContracts2.Messages.Request.Create.To.WhatsAppRecipient.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Intercom.Recipient.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .recipient(let value): try Intercom.Recipient.coder.json(value)
                case .list(let value): try JSON.Array(Intercom.Recipient.coder).json(value)
                case .whatsAppRecipient(let value): try IntercomContracts2.Messages.Request.Create.To.WhatsAppRecipient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension IntercomContracts2.Messages.Request.Create.To {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WhatsAppRecipient: Hashable, Sendable, JSON.Coded {
        public var phone: String
        public var name: String?

        public init(phone: String, name: String? = nil) {
            self.phone = phone
            self.name = name
        }
    }
}

extension IntercomContracts2.Messages.Request.Create.Cc {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Intercom.has(json, ["type", "id"]) { return .recipient(try Intercom.Recipient.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Intercom.Recipient.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .recipient(let value): try Intercom.Recipient.coder.json(value)
                case .list(let value): try JSON.Array(Intercom.Recipient.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension IntercomContracts2.Messages.Request.Create.Bcc {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Intercom.has(json, ["type", "id"]) { return .recipient(try Intercom.Recipient.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Intercom.Recipient.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .recipient(let value): try Intercom.Recipient.coder.json(value)
                case .list(let value): try JSON.Array(Intercom.Recipient.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension IntercomContracts2.Messages.Request.Create {
    public enum MessageType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inApp
        case inapp
        case email
        case whatsapp
        case other(String)
    }
}

extension IntercomContracts2.Messages.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct From: Hashable, Sendable, JSON.Coded {
        public let type: IntercomContracts2.Messages.Request.Create.From.TypeValue
        public var id: Int64
        public var whatsappNumber: String?

        public init(id: Int64, whatsappNumber: String? = nil) {
            self.id = id
            self.whatsappNumber = whatsappNumber
            self.type = .admin
        }

        private init(type: IntercomContracts2.Messages.Request.Create.From.TypeValue, id: Int64, whatsappNumber: String?) {
            self.type = type
            self.id = id
            self.whatsappNumber = whatsappNumber
        }
    }
}

extension IntercomContracts2.Messages.Request.Create {
    public enum To: Hashable, Sendable, JSON.Coded {
        indirect case recipient(Intercom.Recipient)
        indirect case list([Intercom.Recipient])
        indirect case whatsAppRecipient(IntercomContracts2.Messages.Request.Create.To.WhatsAppRecipient)
        case other(JSON)
    }
}

extension IntercomContracts2.Messages.Request.Create {
    public enum Cc: Hashable, Sendable, JSON.Coded {
        indirect case recipient(Intercom.Recipient)
        indirect case list([Intercom.Recipient])
        case other(JSON)
    }
}

extension IntercomContracts2.Messages.Request.Create {
    public enum Bcc: Hashable, Sendable, JSON.Coded {
        indirect case recipient(Intercom.Recipient)
        indirect case list([Intercom.Recipient])
        case other(JSON)
    }
}
