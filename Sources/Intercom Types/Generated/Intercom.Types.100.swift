public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TicketReply: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var partType: Intercom.TicketReply.PartType?
        public var body: String?
        public var createdAt: Int64?
        public var updatedAt: Int64?
        public var author: Intercom.TicketPartAuthor?
        public var attachments: [Intercom.PartAttachment]?
        public var redacted: Bool?
        public var appPackageCode: String?
        public var translations: Intercom.TicketReply.Translations?

        public init(
            type: String? = nil,
            id: String? = nil,
            partType: Intercom.TicketReply.PartType? = nil,
            body: String? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil,
            author: Intercom.TicketPartAuthor? = nil,
            attachments: [Intercom.PartAttachment]? = nil,
            redacted: Bool? = nil,
            appPackageCode: String? = nil,
            translations: Intercom.TicketReply.Translations? = nil
        ) {
            self.type = type
            self.id = id
            self.partType = partType
            self.body = body
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.author = author
            self.attachments = attachments
            self.redacted = redacted
            self.appPackageCode = appPackageCode
            self.translations = translations
        }
    }
}

extension Intercom.TicketReply.PartType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "note": .note
            case "comment": .comment
            case "quick_reply": .quickReply
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .note: "note"
        case .comment: "comment"
        case .quickReply: "quick_reply"
        case .other(let value): value
        }
    }
}

extension Intercom.TicketReply {
    public enum PartType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case note
        case comment
        case quickReply
        case other(String)
    }
}

extension Intercom.TicketReply {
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
