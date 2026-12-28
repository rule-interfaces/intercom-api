import Coder_Macros
public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ticket: Hashable, Sendable, JSON.Coded {
        @Absent(Intercom.Ticket.TypeValue.ticket)
        public let type: Intercom.Ticket.TypeValue
        public var id: String?
        public var ticketId: String?
        public var category: Intercom.Ticket.Category?
        public var channel: String?
        public var ticketAttributes: [String: Intercom.Ticket.TicketAttributes]?
        public var ticketState: Intercom.TicketState?
        public var ticketType: Intercom.TicketType?
        public var contacts: Intercom.TicketContacts?
        public var adminAssigneeId: Int64?
        public var teamAssigneeId: Int64?
        public var createdAt: Int64?
        public var updatedAt: Int64?
        public var open: Bool?
        public var snoozedUntil: Int64?
        public var linkedObjects: Intercom.LinkedObjectList?
        public var ticketParts: Intercom.TicketParts?
        public var isShared: Bool?
        public var companyId: String?
        public var previousTicketStateId: String?

        @inline(never)
        public init(
            id: String? = nil,
            ticketId: String? = nil,
            category: Intercom.Ticket.Category? = nil,
            channel: String? = nil,
            ticketAttributes: [String: Intercom.Ticket.TicketAttributes]? = nil,
            ticketState: Intercom.TicketState? = nil,
            ticketType: Intercom.TicketType? = nil,
            contacts: Intercom.TicketContacts? = nil,
            adminAssigneeId: Int64? = nil,
            teamAssigneeId: Int64? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil,
            open: Bool? = nil,
            snoozedUntil: Int64? = nil,
            linkedObjects: Intercom.LinkedObjectList? = nil,
            ticketParts: Intercom.TicketParts? = nil,
            isShared: Bool? = nil,
            companyId: String? = nil,
            previousTicketStateId: String? = nil
        ) {
            self.id = id
            self.ticketId = ticketId
            self.category = category
            self.channel = channel
            self.ticketAttributes = ticketAttributes
            self.ticketState = ticketState
            self.ticketType = ticketType
            self.contacts = contacts
            self.adminAssigneeId = adminAssigneeId
            self.teamAssigneeId = teamAssigneeId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.open = open
            self.snoozedUntil = snoozedUntil
            self.linkedObjects = linkedObjects
            self.ticketParts = ticketParts
            self.isShared = isShared
            self.companyId = companyId
            self.previousTicketStateId = previousTicketStateId
            self.type = .ticket
        }

        private init(
            type: Intercom.Ticket.TypeValue,
            id: String?,
            ticketId: String?,
            category: Intercom.Ticket.Category?,
            channel: String?,
            ticketAttributes: [String: Intercom.Ticket.TicketAttributes]?,
            ticketState: Intercom.TicketState?,
            ticketType: Intercom.TicketType?,
            contacts: Intercom.TicketContacts?,
            adminAssigneeId: Int64?,
            teamAssigneeId: Int64?,
            createdAt: Int64?,
            updatedAt: Int64?,
            open: Bool?,
            snoozedUntil: Int64?,
            linkedObjects: Intercom.LinkedObjectList?,
            ticketParts: Intercom.TicketParts?,
            isShared: Bool?,
            companyId: String?,
            previousTicketStateId: String?
        ) {
            self.type = type
            self.id = id
            self.ticketId = ticketId
            self.category = category
            self.channel = channel
            self.ticketAttributes = ticketAttributes
            self.ticketState = ticketState
            self.ticketType = ticketType
            self.contacts = contacts
            self.adminAssigneeId = adminAssigneeId
            self.teamAssigneeId = teamAssigneeId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.open = open
            self.snoozedUntil = snoozedUntil
            self.linkedObjects = linkedObjects
            self.ticketParts = ticketParts
            self.isShared = isShared
            self.companyId = companyId
            self.previousTicketStateId = previousTicketStateId
        }
    }
}

extension Intercom.Ticket.TypeValue {
    public var description: String { rawValue }
}

extension Intercom.Ticket.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Customer": .customer
            case "Back-office": .backOffice
            case "Tracker": .tracker
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customer: "Customer"
        case .backOffice: "Back-office"
        case .tracker: "Tracker"
        case .other(let value): value
        }
    }
}

extension Intercom.Ticket.TicketAttributes {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Intercom.FileAttribute.coder).parse(json: json)) }
                if json.isObject { return .fileAttribute(try Intercom.FileAttribute.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .list(let value): try JSON.Array(Intercom.FileAttribute.coder).json(value)
                case .fileAttribute(let value): try Intercom.FileAttribute.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Intercom.Ticket {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ticket
    }
}

extension Intercom.Ticket {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customer
        case backOffice
        case tracker
        case other(String)
    }
}

extension Intercom.Ticket {
    public enum TicketAttributes: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case list([Intercom.FileAttribute])
        indirect case fileAttribute(Intercom.FileAttribute)
        case other(JSON)
    }
}
