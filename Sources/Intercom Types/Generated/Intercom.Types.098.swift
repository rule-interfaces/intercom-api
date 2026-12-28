public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TicketType: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var category: Intercom.TicketType.Category?
        public var name: String?
        public var description: String?
        public var icon: String?
        public var workspaceId: String?
        public var ticketTypeAttributes: Intercom.TicketTypeAttributeList?
        public var ticketStates: Intercom.TicketType.TicketStates?
        public var archived: Bool?
        public var isInternal: Bool?
        public var createdAt: Int64?
        public var updatedAt: Int64?

        public init(
            type: String? = nil,
            id: String? = nil,
            category: Intercom.TicketType.Category? = nil,
            name: String? = nil,
            description: String? = nil,
            icon: String? = nil,
            workspaceId: String? = nil,
            ticketTypeAttributes: Intercom.TicketTypeAttributeList? = nil,
            ticketStates: Intercom.TicketType.TicketStates? = nil,
            archived: Bool? = nil,
            isInternal: Bool? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil
        ) {
            self.type = type
            self.id = id
            self.category = category
            self.name = name
            self.description = description
            self.icon = icon
            self.workspaceId = workspaceId
            self.ticketTypeAttributes = ticketTypeAttributes
            self.ticketStates = ticketStates
            self.archived = archived
            self.isInternal = isInternal
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Intercom.TicketType.Category {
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

extension Intercom.TicketType {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customer
        case backOffice
        case tracker
        case other(String)
    }
}

extension Intercom.TicketType {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TicketStates: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var data: [Intercom.TicketState?]?

        public init(type: String? = nil, data: [Intercom.TicketState?]? = nil) {
            self.type = type
            self.data = data
        }
    }
}
