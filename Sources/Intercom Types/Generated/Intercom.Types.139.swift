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
    public struct ContactReplyIntercomUserIdRequest: Hashable, Sendable, JSON.Coded {
        public var intercomUserId: String
        public let messageType: Intercom.ContactReplyIntercomUserIdRequest.MessageType
        public let type: Intercom.ContactReplyIntercomUserIdRequest.TypeValue
        public var attachmentFiles: [Intercom.ConversationAttachmentFiles]?
        public var body: String?
        public var createdAt: Int64?
        public var attachmentUrls: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?
        public var replyOptions: [Intercom.ContactReplyIntercomUserIdRequest.ReplyOptions]?

        public init(
            intercomUserId: String,
            attachmentFiles: [Intercom.ConversationAttachmentFiles]? = nil,
            body: String? = nil,
            createdAt: Int64? = nil,
            attachmentUrls: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
            replyOptions: [Intercom.ContactReplyIntercomUserIdRequest.ReplyOptions]? = nil
        ) {
            self.intercomUserId = intercomUserId
            self.attachmentFiles = attachmentFiles
            self.body = body
            self.createdAt = createdAt
            self.attachmentUrls = attachmentUrls
            self.replyOptions = replyOptions
            self.messageType = .comment
            self.type = .user
        }

        private init(
            intercomUserId: String,
            messageType: Intercom.ContactReplyIntercomUserIdRequest.MessageType,
            type: Intercom.ContactReplyIntercomUserIdRequest.TypeValue,
            attachmentFiles: [Intercom.ConversationAttachmentFiles]?,
            body: String?,
            createdAt: Int64?,
            attachmentUrls: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?,
            replyOptions: [Intercom.ContactReplyIntercomUserIdRequest.ReplyOptions]?
        ) {
            self.intercomUserId = intercomUserId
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

extension Intercom.ContactReplyIntercomUserIdRequest.MessageType {
    public var description: String { rawValue }
}

extension Intercom.ContactReplyIntercomUserIdRequest.TypeValue {
    public var description: String { rawValue }
}

extension Intercom.ContactReplyIntercomUserIdRequest {
    public enum MessageType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case comment
    }
}

extension Intercom.ContactReplyIntercomUserIdRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Intercom.ContactReplyIntercomUserIdRequest {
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
