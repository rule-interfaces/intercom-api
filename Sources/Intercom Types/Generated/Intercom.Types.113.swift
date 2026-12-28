public import Coder
public import Email
import Email_JSON
public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationSource: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var deliveredAs: String?
        public var userIp: String?
        public var recipients: [Intercom.ConversationSource.Recipients]?
        public var replyTo: [Intercom.ConversationSource.ReplyTo]?
        public var subject: String?
        public var body: String?
        public var author: Intercom.ConversationSourceAuthor?
        public var attachments: [Intercom.PartAttachment]?
        public var url: String?
        public var redacted: Bool?
        public var emailMessageMetadata: Intercom.SourceEmailMessageMetadata?

        public init(
            type: String? = nil,
            id: String? = nil,
            deliveredAs: String? = nil,
            userIp: String? = nil,
            recipients: [Intercom.ConversationSource.Recipients]? = nil,
            replyTo: [Intercom.ConversationSource.ReplyTo]? = nil,
            subject: String? = nil,
            body: String? = nil,
            author: Intercom.ConversationSourceAuthor? = nil,
            attachments: [Intercom.PartAttachment]? = nil,
            url: String? = nil,
            redacted: Bool? = nil,
            emailMessageMetadata: Intercom.SourceEmailMessageMetadata? = nil
        ) {
            self.type = type
            self.id = id
            self.deliveredAs = deliveredAs
            self.userIp = userIp
            self.recipients = recipients
            self.replyTo = replyTo
            self.subject = subject
            self.body = body
            self.author = author
            self.attachments = attachments
            self.url = url
            self.redacted = redacted
            self.emailMessageMetadata = emailMessageMetadata
        }
    }
}

extension Intercom.ConversationSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recipients: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var dropReason: String?

        public init(type: String? = nil, email: Coder::Coder.Text<Email::Email.Address>? = nil, dropReason: String? = nil) {
            self.type = type
            self.email = email
            self.dropReason = dropReason
        }
    }
}

extension Intercom.ConversationSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplyTo: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var name: String?

        public init(email: Coder::Coder.Text<Email::Email.Address>? = nil, name: String? = nil) {
            self.email = email
            self.name = name
        }
    }
}
