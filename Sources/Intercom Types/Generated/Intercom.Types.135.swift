public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationPart: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var partType: String?
        public var body: String?
        public var createdAt: Int64?
        public var updatedAt: Int64?
        public var notifiedAt: Int64?
        public var userIp: String?
        public var assignedTo: Intercom.Reference?
        public var adminAssigneeId: Int64?
        public var teamAssigneeId: Int64?
        public var author: Intercom.ConversationPartAuthor?
        public var attachments: [Intercom.PartAttachment]?
        public var externalId: String?
        public var redacted: Bool?
        public var receipts: Intercom.ConversationPart.Receipts?
        public var emailMessageMetadata: Intercom.EmailMessageMetadata?
        public var metadata: Intercom.ConversationPartMetadata?
        public var state: Intercom.ConversationPart.State?
        public var tags: [Intercom.TagBasic]?
        public var eventDetails: Intercom.EventDetails?
        public var appPackageCode: String?
        public var translations: Intercom.ConversationPart.Translations?

        public init(
            type: String? = nil,
            id: String? = nil,
            partType: String? = nil,
            body: String? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil,
            notifiedAt: Int64? = nil,
            userIp: String? = nil,
            assignedTo: Intercom.Reference? = nil,
            adminAssigneeId: Int64? = nil,
            teamAssigneeId: Int64? = nil,
            author: Intercom.ConversationPartAuthor? = nil,
            attachments: [Intercom.PartAttachment]? = nil,
            externalId: String? = nil,
            redacted: Bool? = nil,
            receipts: Intercom.ConversationPart.Receipts? = nil,
            emailMessageMetadata: Intercom.EmailMessageMetadata? = nil,
            metadata: Intercom.ConversationPartMetadata? = nil,
            state: Intercom.ConversationPart.State? = nil,
            tags: [Intercom.TagBasic]? = nil,
            eventDetails: Intercom.EventDetails? = nil,
            appPackageCode: String? = nil,
            translations: Intercom.ConversationPart.Translations? = nil
        ) {
            self.type = type
            self.id = id
            self.partType = partType
            self.body = body
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.notifiedAt = notifiedAt
            self.userIp = userIp
            self.assignedTo = assignedTo
            self.adminAssigneeId = adminAssigneeId
            self.teamAssigneeId = teamAssigneeId
            self.author = author
            self.attachments = attachments
            self.externalId = externalId
            self.redacted = redacted
            self.receipts = receipts
            self.emailMessageMetadata = emailMessageMetadata
            self.metadata = metadata
            self.state = state
            self.tags = tags
            self.eventDetails = eventDetails
            self.appPackageCode = appPackageCode
            self.translations = translations
        }
    }
}

extension Intercom.ConversationPart.Receipts.OverallState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "failed_to_send": .failedToSend
            case "sending": .sending
            case "sent": .sent
            case "seen": .seen
            case "partially_sent": .partiallySent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failedToSend: "failed_to_send"
        case .sending: "sending"
        case .sent: "sent"
        case .seen: "seen"
        case .partiallySent: "partially_sent"
        case .other(let value): value
        }
    }
}

extension Intercom.ConversationPart.Receipts.Recipients.ParticipantType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "admin": .admin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .admin: "admin"
        case .other(let value): value
        }
    }
}

extension Intercom.ConversationPart.Receipts.Recipients.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sending": .sending
            case "sent": .sent
            case "seen": .seen
            case "failed_to_send": .failedToSend
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sending: "sending"
        case .sent: "sent"
        case .seen: "seen"
        case .failedToSend: "failed_to_send"
        case .other(let value): value
        }
    }
}

extension Intercom.ConversationPart.Receipts.Recipients.ErrorCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "email_address_ignored": .emailAddressIgnored
            case "user_suppressed": .userSuppressed
            case "user_marked_as_spam": .userMarkedAsSpam
            case "user_mailbox_full_suppressed": .userMailboxFullSuppressed
            case "user_bounced": .userBounced
            case "user_not_contactable": .userNotContactable
            case "banned_domain": .bannedDomain
            case "reply_to_sender_only": .replyToSenderOnly
            case "suppress_cc_emails": .suppressCcEmails
            case "unverified_cc_recipient": .unverifiedCcRecipient
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .emailAddressIgnored: "email_address_ignored"
        case .userSuppressed: "user_suppressed"
        case .userMarkedAsSpam: "user_marked_as_spam"
        case .userMailboxFullSuppressed: "user_mailbox_full_suppressed"
        case .userBounced: "user_bounced"
        case .userNotContactable: "user_not_contactable"
        case .bannedDomain: "banned_domain"
        case .replyToSenderOnly: "reply_to_sender_only"
        case .suppressCcEmails: "suppress_cc_emails"
        case .unverifiedCcRecipient: "unverified_cc_recipient"
        case .other(let value): value
        }
    }
}

extension Intercom.ConversationPart.Receipts.Recipients {
    public enum ParticipantType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case admin
        case other(String)
    }
}

extension Intercom.ConversationPart.Receipts.Recipients {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sending
        case sent
        case seen
        case failedToSend
        case other(String)
    }
}

extension Intercom.ConversationPart.Receipts.Recipients {
    public enum ErrorCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case emailAddressIgnored
        case userSuppressed
        case userMarkedAsSpam
        case userMailboxFullSuppressed
        case userBounced
        case userNotContactable
        case bannedDomain
        case replyToSenderOnly
        case suppressCcEmails
        case unverifiedCcRecipient
        case other(String)
    }
}

extension Intercom.ConversationPart.Receipts {
    public enum OverallState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failedToSend
        case sending
        case sent
        case seen
        case partiallySent
        case other(String)
    }
}

extension Intercom.ConversationPart.Receipts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recipients: Hashable, Sendable, JSON.Coded {
        public var participantId: String?
        public var participantType: Intercom.ConversationPart.Receipts.Recipients.ParticipantType?
        public var state: Intercom.ConversationPart.Receipts.Recipients.State?
        public var channel: String?
        public var stateUpdatedAt: Int64?
        public var errorCode: Intercom.ConversationPart.Receipts.Recipients.ErrorCode?
        public var address: String?

        public init(
            participantId: String? = nil,
            participantType: Intercom.ConversationPart.Receipts.Recipients.ParticipantType? = nil,
            state: Intercom.ConversationPart.Receipts.Recipients.State? = nil,
            channel: String? = nil,
            stateUpdatedAt: Int64? = nil,
            errorCode: Intercom.ConversationPart.Receipts.Recipients.ErrorCode? = nil,
            address: String? = nil
        ) {
            self.participantId = participantId
            self.participantType = participantType
            self.state = state
            self.channel = channel
            self.stateUpdatedAt = stateUpdatedAt
            self.errorCode = errorCode
            self.address = address
        }
    }
}

extension Intercom.ConversationPart.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "open": .open
            case "closed": .closed
            case "snoozed": .snoozed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "open"
        case .closed: "closed"
        case .snoozed: "snoozed"
        case .other(let value): value
        }
    }
}

extension Intercom.ConversationPart {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Receipts: Hashable, Sendable, JSON.Coded {
        public var overallState: Intercom.ConversationPart.Receipts.OverallState?
        public var recipients: [Intercom.ConversationPart.Receipts.Recipients]?

        public init(overallState: Intercom.ConversationPart.Receipts.OverallState? = nil, recipients: [Intercom.ConversationPart.Receipts.Recipients]? = nil) {
            self.overallState = overallState
            self.recipients = recipients
        }
    }
}

extension Intercom.ConversationPart {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case closed
        case snoozed
        case other(String)
    }
}

extension Intercom.ConversationPart {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Translations: Hashable, Sendable, JSON.Coded {
        public var original: String?
        @Rest
        public var additional: [String: String]

        public init(original: String? = nil, additional: [String: String] = [:]) {
            self.original = original
            self.additional = additional
        }
    }
}
