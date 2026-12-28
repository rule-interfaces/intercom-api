public import Coder
public import IETF_RFC_3986
public import Intercom_Types_1
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminReplyConversationRequest: Hashable, Sendable, JSON.Coded {
        public var messageType: Intercom.AdminReplyConversationRequest.MessageType
        public let type: Intercom.AdminReplyConversationRequest.TypeValue
        public var adminId: String
        public var body: String?
        public var createdAt: Int64?
        public var replyOptions: [Intercom.QuickReplyOption]?
        public var attachmentUrls: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?
        public var attachmentFiles: [Intercom.ConversationAttachmentFiles]?
        public var skipNotifications: Bool?
        public var assigneeId: String?
        public var skipReopen: Bool?

        public init(
            messageType: Intercom.AdminReplyConversationRequest.MessageType,
            adminId: String,
            body: String? = nil,
            createdAt: Int64? = nil,
            replyOptions: [Intercom.QuickReplyOption]? = nil,
            attachmentUrls: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
            attachmentFiles: [Intercom.ConversationAttachmentFiles]? = nil,
            skipNotifications: Bool? = nil,
            assigneeId: String? = nil,
            skipReopen: Bool? = nil
        ) {
            self.messageType = messageType
            self.adminId = adminId
            self.body = body
            self.createdAt = createdAt
            self.replyOptions = replyOptions
            self.attachmentUrls = attachmentUrls
            self.attachmentFiles = attachmentFiles
            self.skipNotifications = skipNotifications
            self.assigneeId = assigneeId
            self.skipReopen = skipReopen
            self.type = .admin
        }

        private init(
            messageType: Intercom.AdminReplyConversationRequest.MessageType,
            type: Intercom.AdminReplyConversationRequest.TypeValue,
            adminId: String,
            body: String?,
            createdAt: Int64?,
            replyOptions: [Intercom.QuickReplyOption]?,
            attachmentUrls: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?,
            attachmentFiles: [Intercom.ConversationAttachmentFiles]?,
            skipNotifications: Bool?,
            assigneeId: String?,
            skipReopen: Bool?
        ) {
            self.messageType = messageType
            self.type = type
            self.adminId = adminId
            self.body = body
            self.createdAt = createdAt
            self.replyOptions = replyOptions
            self.attachmentUrls = attachmentUrls
            self.attachmentFiles = attachmentFiles
            self.skipNotifications = skipNotifications
            self.assigneeId = assigneeId
            self.skipReopen = skipReopen
        }
    }
}

extension Intercom.AdminReplyConversationRequest.MessageType {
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

extension Intercom.AdminReplyConversationRequest.TypeValue {
    public var description: String { rawValue }
}

extension Intercom.AdminReplyConversationRequest {
    public enum MessageType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case comment
        case note
        case quickReply
        case other(String)
    }
}

extension Intercom.AdminReplyConversationRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case admin
    }
}
