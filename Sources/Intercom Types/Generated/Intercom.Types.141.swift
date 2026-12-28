public import Coder
public import IETF_RFC_3986
public import IETF_RFC_9562
public import Intercom_Types_1
public import JSON
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactReplyUserIdRequest: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public let messageType: Intercom.ContactReplyUserIdRequest.MessageType
        public let type: Intercom.ContactReplyUserIdRequest.TypeValue
        public var attachmentFiles: [Intercom.ConversationAttachmentFiles]?
        public var body: String?
        public var createdAt: Int64?
        public var attachmentUrls: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?
        public var replyOptions: [Intercom.ContactReplyUserIdRequest.ReplyOptions]?

        public init(
            userId: String,
            attachmentFiles: [Intercom.ConversationAttachmentFiles]? = nil,
            body: String? = nil,
            createdAt: Int64? = nil,
            attachmentUrls: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
            replyOptions: [Intercom.ContactReplyUserIdRequest.ReplyOptions]? = nil
        ) {
            self.userId = userId
            self.attachmentFiles = attachmentFiles
            self.body = body
            self.createdAt = createdAt
            self.attachmentUrls = attachmentUrls
            self.replyOptions = replyOptions
            self.messageType = .comment
            self.type = .user
        }

        private init(
            userId: String,
            messageType: Intercom.ContactReplyUserIdRequest.MessageType,
            type: Intercom.ContactReplyUserIdRequest.TypeValue,
            attachmentFiles: [Intercom.ConversationAttachmentFiles]?,
            body: String?,
            createdAt: Int64?,
            attachmentUrls: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?,
            replyOptions: [Intercom.ContactReplyUserIdRequest.ReplyOptions]?
        ) {
            self.userId = userId
            self.messageType = messageType
            self.type = type
            self.attachmentFiles = attachmentFiles
            self.body = body
            self.createdAt = createdAt
            self.attachmentUrls = attachmentUrls
            self.replyOptions = replyOptions
        }
    }
}

extension Intercom.ContactReplyUserIdRequest.MessageType {
    public var description: String { rawValue }
}

extension Intercom.ContactReplyUserIdRequest.TypeValue {
    public var description: String { rawValue }
}

extension Intercom.ContactReplyUserIdRequest {
    public enum MessageType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case comment
    }
}

extension Intercom.ContactReplyUserIdRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Intercom.ContactReplyUserIdRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplyOptions: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(text: String, uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.text = text
            self.uuid = uuid
        }
    }
}
