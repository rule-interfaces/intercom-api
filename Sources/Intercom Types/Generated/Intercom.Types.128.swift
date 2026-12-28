public import Coder
public import IETF_RFC_3986
public import Intercom_Types_1
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BotReplyConversationRequest: Hashable, Sendable, JSON.Coded {
        public var messageType: Intercom.BotReplyConversationRequest.MessageType
        public let type: Intercom.BotReplyConversationRequest.TypeValue
        public var botId: String
        public var body: String?
        public var createdAt: Int64?
        public var replyOptions: [Intercom.QuickReplyOption]?
        public var attachmentUrls: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?
        public var skipNotifications: Bool?

        public init(
            messageType: Intercom.BotReplyConversationRequest.MessageType,
            botId: String,
            body: String? = nil,
            createdAt: Int64? = nil,
            replyOptions: [Intercom.QuickReplyOption]? = nil,
            attachmentUrls: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
            skipNotifications: Bool? = nil
        ) {
            self.messageType = messageType
            self.botId = botId
            self.body = body
            self.createdAt = createdAt
            self.replyOptions = replyOptions
            self.attachmentUrls = attachmentUrls
            self.skipNotifications = skipNotifications
            self.type = .bot
        }

        private init(
            messageType: Intercom.BotReplyConversationRequest.MessageType,
            type: Intercom.BotReplyConversationRequest.TypeValue,
            botId: String,
            body: String?,
            createdAt: Int64?,
            replyOptions: [Intercom.QuickReplyOption]?,
            attachmentUrls: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?,
            skipNotifications: Bool?
        ) {
            self.messageType = messageType
            self.type = type
            self.botId = botId
            self.body = body
            self.createdAt = createdAt
            self.replyOptions = replyOptions
            self.attachmentUrls = attachmentUrls
            self.skipNotifications = skipNotifications
        }
    }
}

extension Intercom.BotReplyConversationRequest.MessageType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "comment": .comment
            case "note": .note
            case "quick_reply": .quickReply
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .comment: "comment"
        case .note: "note"
        case .quickReply: "quick_reply"
        case .other(let value): value
        }
    }
}

extension Intercom.BotReplyConversationRequest.TypeValue {
    public var description: String { rawValue }
}

extension Intercom.BotReplyConversationRequest {
    public enum MessageType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case comment
        case note
        case quickReply
        case other(String)
    }
}

extension Intercom.BotReplyConversationRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bot
    }
}
