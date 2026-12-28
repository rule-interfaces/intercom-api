public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts2.Tickets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Enqueue: Enqueue.Interface, Sendable {
        public protocol Interface {
            func create(_ request: IntercomContracts2.Tickets.Enqueue.Request.Create) async throws(Intercom.Failure) -> Intercom.Jobs
        }
    }
}

extension IntercomContracts2.Tickets.Enqueue: HTTP.Interface {}

extension IntercomContracts2.Tickets.Enqueue.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "tickets/enqueue"
        HTTP.Body.json(IntercomContracts2.Tickets.Enqueue.Request.Create.self)
    }
}

extension IntercomContracts2.Tickets.Enqueue {
    public enum Request {}
}

extension IntercomContracts2.Tickets.Enqueue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ticketTypeId: String
        public var skipNotifications: Bool?
        public var contacts: [IntercomContracts2.Tickets.Enqueue.Request.Create.Contacts]?
        public var conversationToLinkId: String?
        public var companyId: String?
        public var createdAt: Int64?
        public var ticketAttributes: [String: IntercomContracts2.Tickets.Enqueue.Request.Create.TicketAttributes]?
        public var assignment: IntercomContracts2.Tickets.Enqueue.Request.Create.Assignment?
        public var channel: String?

        public init(
            ticketTypeId: String,
            skipNotifications: Bool? = nil,
            contacts: [IntercomContracts2.Tickets.Enqueue.Request.Create.Contacts]? = nil,
            conversationToLinkId: String? = nil,
            companyId: String? = nil,
            createdAt: Int64? = nil,
            ticketAttributes: [String: IntercomContracts2.Tickets.Enqueue.Request.Create.TicketAttributes]? = nil,
            assignment: IntercomContracts2.Tickets.Enqueue.Request.Create.Assignment? = nil,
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

extension IntercomContracts2.Tickets.Enqueue.Request.Create.Contacts {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Intercom.has(json, ["id"]) { return .id(try IntercomContracts2.Tickets.Enqueue.Request.Create.Contacts.Id.coder.parse(json: json)) }
                if json.isObject && Intercom.has(json, ["external_id"]) { return .externalId(try IntercomContracts2.Tickets.Enqueue.Request.Create.Contacts.ExternalId.coder.parse(json: json)) }
                if json.isObject && Intercom.has(json, ["email"]) { return .email(try IntercomContracts2.Tickets.Enqueue.Request.Create.Contacts.Email.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .id(let value): try IntercomContracts2.Tickets.Enqueue.Request.Create.Contacts.Id.coder.json(value)
                case .externalId(let value): try IntercomContracts2.Tickets.Enqueue.Request.Create.Contacts.ExternalId.coder.json(value)
                case .email(let value): try IntercomContracts2.Tickets.Enqueue.Request.Create.Contacts.Email.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension IntercomContracts2.Tickets.Enqueue.Request.Create.Contacts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Id: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension IntercomContracts2.Tickets.Enqueue.Request.Create.Contacts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalId: Hashable, Sendable, JSON.Coded {
        public var externalId: String

        public init(externalId: String) {
            self.externalId = externalId
        }
    }
}

extension IntercomContracts2.Tickets.Enqueue.Request.Create.Contacts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Email: Hashable, Sendable, JSON.Coded {
        public var email: String

        public init(email: String) {
            self.email = email
        }
    }
}

extension IntercomContracts2.Tickets.Enqueue.Request.Create.TicketAttributes {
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

extension IntercomContracts2.Tickets.Enqueue.Request.Create {
    public enum Contacts: Hashable, Sendable, JSON.Coded {
        indirect case id(IntercomContracts2.Tickets.Enqueue.Request.Create.Contacts.Id)
        indirect case externalId(IntercomContracts2.Tickets.Enqueue.Request.Create.Contacts.ExternalId)
        indirect case email(IntercomContracts2.Tickets.Enqueue.Request.Create.Contacts.Email)
        case other(JSON)
    }
}

extension IntercomContracts2.Tickets.Enqueue.Request.Create {
    public enum TicketAttributes: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case integerList([Int64])
        indirect case textList([String])
        case other(JSON)
    }
}

extension IntercomContracts2.Tickets.Enqueue.Request.Create {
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
