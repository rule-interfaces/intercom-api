public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WhatsappMessageStatus: Hashable, Sendable, JSON.Coded {
        public var conversationId: String?
        public var status: Intercom.WhatsappMessageStatus.Status?
        public var type: String?
        public var createdAt: Int64?
        public var updatedAt: Int64?
        public var templateName: String?
        public var messageId: String?
        public var error: Intercom.WhatsappMessageStatus.Error?

        public init(
            conversationId: String? = nil,
            status: Intercom.WhatsappMessageStatus.Status? = nil,
            type: String? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil,
            templateName: String? = nil,
            messageId: String? = nil,
            error: Intercom.WhatsappMessageStatus.Error? = nil
        ) {
            self.conversationId = conversationId
            self.status = status
            self.type = type
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.templateName = templateName
            self.messageId = messageId
            self.error = error
        }
    }
}

extension Intercom.WhatsappMessageStatus.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sent": .sent
            case "delivered": .delivered
            case "read": .read
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sent: "sent"
        case .delivered: "delivered"
        case .read: "read"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Intercom.WhatsappMessageStatus {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sent
        case delivered
        case read
        case failed
        case other(String)
    }
}

extension Intercom.WhatsappMessageStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var message: String?
        public var details: String?

        public init(message: String? = nil, details: String? = nil) {
            self.message = message
            self.details = details
        }
    }
}
