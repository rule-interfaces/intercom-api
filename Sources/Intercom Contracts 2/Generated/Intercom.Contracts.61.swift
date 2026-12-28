public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import IETF_RFC_9562
public import Intercom_Types
public import Intercom_Types_1
public import Interface
public import JSON
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension IntercomContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tickets: Tickets.Interface, Sendable {
        public protocol Interface {
            var tags: IntercomContracts2.Tickets.Tags { get }
            var linkedConversations: IntercomContracts2.Tickets.LinkedConversations { get }
            var enqueue: IntercomContracts2.Tickets.Enqueue { get }
            var search: IntercomContracts2.Tickets.Search { get }
            func reply(ticketId: String, _ request: IntercomContracts2.Tickets.Request.Reply) async throws(Intercom.Failure) -> Intercom.TicketReply
            func create(_ request: IntercomContracts2.Tickets.Request.Create) async throws(Intercom.Failure) -> Intercom.Ticket?
            func get(ticketId: String) async throws(Intercom.Failure) -> Intercom.Ticket?
            func update(ticketId: String, _ request: IntercomContracts2.Tickets.Request.Update) async throws(Intercom.Failure) -> Intercom.Ticket?
            func delete(ticketId: String) async throws(Intercom.Failure) -> Intercom.TicketDeleted
            func changeType(ticketId: String, _ request: IntercomContracts2.Tickets.Request.ChangeType) async throws(Intercom.Failure) -> Intercom.Ticket?
        }
    }
}

extension IntercomContracts2.Tickets: HTTP.Interface {}

extension IntercomContracts2.Tickets.Reply: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "tickets"
        \.ticketId
        "reply"
        HTTP.Body.json(IntercomContracts2.Tickets.Request.Reply.self)
    }
}

extension IntercomContracts2.Tickets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "tickets"
        HTTP.Body.json(IntercomContracts2.Tickets.Request.Create.self)
    }
}

extension IntercomContracts2.Tickets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "tickets"
        \.ticketId
    }
}

extension IntercomContracts2.Tickets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "tickets"
        \.ticketId
        HTTP.Body.json(IntercomContracts2.Tickets.Request.Update.self)
    }
}

extension IntercomContracts2.Tickets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "tickets"
        \.ticketId
    }
}

extension IntercomContracts2.Tickets.ChangeType: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "tickets"
        \.ticketId
        "change_type"
        HTTP.Body.json(IntercomContracts2.Tickets.Request.ChangeType.self)
    }
}

extension IntercomContracts2.Tickets {
    public enum Request {}
}

extension IntercomContracts2.Tickets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reply: Hashable, Sendable, JSON.Coded {
        public var messageType: IntercomContracts2.Tickets.Request.Reply.MessageType
        public var type: IntercomContracts2.Tickets.Request.Reply.TypeValue
        public var skipNotifications: Bool?
        public var intercomUserId: String?
        public var body: String?
        public var createdAt: Int64?
        public var attachmentUrls: IntercomContracts2.Tickets.Request.Reply.AttachmentUrls?
        public var replyOptions: IntercomContracts2.Tickets.Request.Reply.ReplyOptions?
        public var userId: String?
        public var email: String?
        public var adminId: String?
        public var attachmentFiles: [Intercom.ConversationAttachmentFiles]?
        public var crossPost: Bool?

        public init(
            messageType: IntercomContracts2.Tickets.Request.Reply.MessageType,
            type: IntercomContracts2.Tickets.Request.Reply.TypeValue,
            skipNotifications: Bool? = nil,
            intercomUserId: String? = nil,
            body: String? = nil,
            createdAt: Int64? = nil,
            attachmentUrls: IntercomContracts2.Tickets.Request.Reply.AttachmentUrls? = nil,
            replyOptions: IntercomContracts2.Tickets.Request.Reply.ReplyOptions? = nil,
            userId: String? = nil,
            email: String? = nil,
            adminId: String? = nil,
            attachmentFiles: [Intercom.ConversationAttachmentFiles]? = nil,
            crossPost: Bool? = nil
        ) {
            self.messageType = messageType
            self.type = type
            self.skipNotifications = skipNotifications
            self.intercomUserId = intercomUserId
            self.body = body
            self.createdAt = createdAt
            self.attachmentUrls = attachmentUrls
            self.replyOptions = replyOptions
            self.userId = userId
            self.email = email
            self.adminId = adminId
            self.attachmentFiles = attachmentFiles
            self.crossPost = crossPost
        }
    }
}

extension IntercomContracts2.Tickets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ticketTypeId: String
        public var skipNotifications: Bool?
        public var contacts: [IntercomContracts2.Tickets.Request.Create.Contacts]?
        public var conversationToLinkId: String?
        public var companyId: String?
        public var createdAt: Int64?
        public var ticketAttributes: [String: IntercomContracts2.Tickets.Request.Create.TicketAttributes]?
        public var assignment: IntercomContracts2.Tickets.Request.Create.Assignment?
        public var channel: String?

        public init(
            ticketTypeId: String,
            skipNotifications: Bool? = nil,
            contacts: [IntercomContracts2.Tickets.Request.Create.Contacts]? = nil,
            conversationToLinkId: String? = nil,
            companyId: String? = nil,
            createdAt: Int64? = nil,
            ticketAttributes: [String: IntercomContracts2.Tickets.Request.Create.TicketAttributes]? = nil,
            assignment: IntercomContracts2.Tickets.Request.Create.Assignment? = nil,
            channel: String? = nil
        ) {
            self.ticketTypeId = ticketTypeId
            self.skipNotifications = skipNotifications
            self.contacts = contacts
            self.conversationToLinkId = conversationToLinkId
            self.companyId = companyId
            self.createdAt = createdAt
            self.ticketAttributes = ticketAttributes
            self.assignment = assignment
            self.channel = channel
        }
    }
}

extension IntercomContracts2.Tickets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var skipNotifications: Bool?
        public var ticketAttributes: JSON?
        public var ticketStateId: String?
        public var companyId: String?
        public var open: Bool?
        public var isShared: Bool?
        public var snoozedUntil: Int64?
        public var adminId: Int64?
        public var assigneeId: String?

        public init(
            skipNotifications: Bool? = nil,
            ticketAttributes: JSON? = nil,
            ticketStateId: String? = nil,
            companyId: String? = nil,
            open: Bool? = nil,
            isShared: Bool? = nil,
            snoozedUntil: Int64? = nil,
            adminId: Int64? = nil,
            assigneeId: String? = nil
        ) {
            self.skipNotifications = skipNotifications
            self.ticketAttributes = ticketAttributes
            self.ticketStateId = ticketStateId
            self.companyId = companyId
            self.open = open
            self.isShared = isShared
            self.snoozedUntil = snoozedUntil
            self.adminId = adminId
            self.assigneeId = assigneeId
        }
    }
}

extension IntercomContracts2.Tickets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChangeType: Hashable, Sendable, JSON.Coded {
        public var ticketTypeId: String
        public var ticketStateId: String
        public var ticketAttributes: JSON?

        public init(ticketTypeId: String, ticketStateId: String, ticketAttributes: JSON? = nil) {
            self.ticketTypeId = ticketTypeId
            self.ticketStateId = ticketStateId
            self.ticketAttributes = ticketAttributes
        }
    }
}

extension IntercomContracts2.Tickets.Request.Reply.MessageType {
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

extension IntercomContracts2.Tickets.Request.Reply.TypeValue {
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

extension IntercomContracts2.Tickets.Request.Reply.AttachmentUrls {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray {
                    do throws(JSON.Error) {
                        return .attachmentUrls(try JSON.Array(Coder::Coder.Text<IETF.RFC.`3986`.URI>.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .uriList(try JSON.Array(Coder::Coder.Text<IETF.RFC.`3986`.URI>.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .attachmentUrls(let value): try JSON.Array(Coder::Coder.Text<IETF.RFC.`3986`.URI>.coder).json(value)
                case .uriList(let value): try JSON.Array(Coder::Coder.Text<IETF.RFC.`3986`.URI>.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension IntercomContracts2.Tickets.Request.Reply.ReplyOptions {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray {
                    do throws(JSON.Error) {
                        return .contactQuickReply(try JSON.Array(IntercomContracts2.Tickets.Request.Reply.ReplyOptions.ContactQuickReply.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .quickReplyOptions(try JSON.Array(IntercomContracts2.Tickets.Request.Reply.ReplyOptions.QuickReplyOptions.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .contactQuickReply(let value): try JSON.Array(IntercomContracts2.Tickets.Request.Reply.ReplyOptions.ContactQuickReply.coder).json(value)
                case .quickReplyOptions(let value): try JSON.Array(IntercomContracts2.Tickets.Request.Reply.ReplyOptions.QuickReplyOptions.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension IntercomContracts2.Tickets.Request.Reply.ReplyOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactQuickReply: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(text: String, uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.text = text
            self.uuid = uuid
        }
    }
}

extension IntercomContracts2.Tickets.Request.Reply.ReplyOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuickReplyOptions: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(text: String, uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.text = text
            self.uuid = uuid
        }
    }
}

extension IntercomContracts2.Tickets.Request.Reply {
    public enum MessageType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case comment
        case note
        case quickReply
        case other(String)
    }
}

extension IntercomContracts2.Tickets.Request.Reply {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case admin
        case other(String)
    }
}

extension IntercomContracts2.Tickets.Request.Reply {
    public enum AttachmentUrls: Hashable, Sendable, JSON.Coded {
        indirect case attachmentUrls([Coder::Coder.Text<IETF.RFC.`3986`.URI>])
        indirect case uriList([Coder::Coder.Text<IETF.RFC.`3986`.URI>])
        case other(JSON)
    }
}

extension IntercomContracts2.Tickets.Request.Reply {
    public enum ReplyOptions: Hashable, Sendable, JSON.Coded {
        indirect case contactQuickReply([IntercomContracts2.Tickets.Request.Reply.ReplyOptions.ContactQuickReply])
        indirect case quickReplyOptions([IntercomContracts2.Tickets.Request.Reply.ReplyOptions.QuickReplyOptions])
        case other(JSON)
    }
}

extension IntercomContracts2.Tickets.Request.Create.Contacts {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Intercom.has(json, ["id"]) { return .id(try IntercomContracts2.Tickets.Request.Create.Contacts.Id.coder.parse(json: json)) }
                if json.isObject && Intercom.has(json, ["external_id"]) { return .externalId(try IntercomContracts2.Tickets.Request.Create.Contacts.ExternalId.coder.parse(json: json)) }
                if json.isObject && Intercom.has(json, ["email"]) { return .email(try IntercomContracts2.Tickets.Request.Create.Contacts.Email.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .id(let value): try IntercomContracts2.Tickets.Request.Create.Contacts.Id.coder.json(value)
                case .externalId(let value): try IntercomContracts2.Tickets.Request.Create.Contacts.ExternalId.coder.json(value)
                case .email(let value): try IntercomContracts2.Tickets.Request.Create.Contacts.Email.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension IntercomContracts2.Tickets.Request.Create.Contacts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Id: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension IntercomContracts2.Tickets.Request.Create.Contacts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalId: Hashable, Sendable, JSON.Coded {
        public var externalId: String

        public init(externalId: String) {
            self.externalId = externalId
        }
    }
}

extension IntercomContracts2.Tickets.Request.Create.Contacts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Email: Hashable, Sendable, JSON.Coded {
        public var email: String

        public init(email: String) {
            self.email = email
        }
    }
}

extension IntercomContracts2.Tickets.Request.Create.TicketAttributes {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .integerList(try JSON.Array(Int64.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .textList(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .integerList(let value): try JSON.Array(Int64.coder).json(value)
                case .textList(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension IntercomContracts2.Tickets.Request.Create {
    public enum Contacts: Hashable, Sendable, JSON.Coded {
        indirect case id(IntercomContracts2.Tickets.Request.Create.Contacts.Id)
        indirect case externalId(IntercomContracts2.Tickets.Request.Create.Contacts.ExternalId)
        indirect case email(IntercomContracts2.Tickets.Request.Create.Contacts.Email)
        case other(JSON)
    }
}

extension IntercomContracts2.Tickets.Request.Create {
    public enum TicketAttributes: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case integerList([Int64])
        indirect case textList([String])
        case other(JSON)
    }
}

extension IntercomContracts2.Tickets.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Assignment: Hashable, Sendable, JSON.Coded {
        public var adminAssigneeId: String?
        public var teamAssigneeId: String?

        public init(adminAssigneeId: String? = nil, teamAssigneeId: String? = nil) {
            self.adminAssigneeId = adminAssigneeId
            self.teamAssigneeId = teamAssigneeId
        }
    }
}
