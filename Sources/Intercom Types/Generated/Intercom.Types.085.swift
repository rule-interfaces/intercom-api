public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Message: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var createdAt: Int64
        public var body: String
        public var messageType: Intercom.Message.MessageType
        public var subject: String?
        public var conversationId: String?
        public var owner: Intercom.Admin?
        public var template: String?
        public var externalId: String?
        public var whatsappMessageId: String?

        public init(
            type: String,
            id: String,
            createdAt: Int64,
            body: String,
            messageType: Intercom.Message.MessageType,
            subject: String? = nil,
            conversationId: String? = nil,
            owner: Intercom.Admin? = nil,
            template: String? = nil,
            externalId: String? = nil,
            whatsappMessageId: String? = nil
        ) {
            self.type = type
            self.id = id
            self.createdAt = createdAt
            self.body = body
            self.messageType = messageType
            self.subject = subject
            self.conversationId = conversationId
            self.owner = owner
            self.template = template
            self.externalId = externalId
            self.whatsappMessageId = whatsappMessageId
        }
    }
}

extension Intercom.Message.MessageType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "email": .email
            case "inapp": .inapp
            case "facebook": .facebook
            case "twitter": .twitter
            case "whatsapp": .whatsapp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "email"
        case .inapp: "inapp"
        case .facebook: "facebook"
        case .twitter: "twitter"
        case .whatsapp: "whatsapp"
        case .other(let value): value
        }
    }
}

extension Intercom.Message {
    public enum MessageType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case inapp
        case facebook
        case twitter
        case whatsapp
        case other(String)
    }
}
