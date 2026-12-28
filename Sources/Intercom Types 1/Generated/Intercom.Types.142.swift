public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TicketStateDetailed: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var category: Intercom.TicketStateDetailed.Category?
        public var internalLabel: String?
        public var externalLabel: String?
        public var archived: Bool?
        public var ticketTypes: Intercom.TicketStateDetailed.TicketTypes?

        public init(
            type: String? = nil,
            id: String? = nil,
            category: Intercom.TicketStateDetailed.Category? = nil,
            internalLabel: String? = nil,
            externalLabel: String? = nil,
            archived: Bool? = nil,
            ticketTypes: Intercom.TicketStateDetailed.TicketTypes? = nil
        ) {
            self.type = type
            self.id = id
            self.category = category
            self.internalLabel = internalLabel
            self.externalLabel = externalLabel
            self.archived = archived
            self.ticketTypes = ticketTypes
        }
    }
}

extension Intercom.TicketStateDetailed.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "submitted": .submitted
            case "in_progress": .inProgress
            case "waiting_on_customer": .waitingOnCustomer
            case "resolved": .resolved
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .submitted: "submitted"
        case .inProgress: "in_progress"
        case .waitingOnCustomer: "waiting_on_customer"
        case .resolved: "resolved"
        case .other(let value): value
        }
    }
}

extension Intercom.TicketStateDetailed.TicketTypes.Data.Category {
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

extension Intercom.TicketStateDetailed.TicketTypes.Data {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customer
        case backOffice
        case tracker
        case other(String)
    }
}

extension Intercom.TicketStateDetailed.TicketTypes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var name: String?
        public var description: String?
        public var icon: String?
        public var archived: Bool?
        public var isInternal: Bool?
        public var category: Intercom.TicketStateDetailed.TicketTypes.Data.Category?

        public init(
            type: String? = nil,
            id: String? = nil,
            name: String? = nil,
            description: String? = nil,
            icon: String? = nil,
            archived: Bool? = nil,
            isInternal: Bool? = nil,
            category: Intercom.TicketStateDetailed.TicketTypes.Data.Category? = nil
        ) {
            self.type = type
            self.id = id
            self.name = name
            self.description = description
            self.icon = icon
            self.archived = archived
            self.isInternal = isInternal
            self.category = category
        }
    }
}

extension Intercom.TicketStateDetailed {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case submitted
        case inProgress
        case waitingOnCustomer
        case resolved
        case other(String)
    }
}

extension Intercom.TicketStateDetailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TicketTypes: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var data: [Intercom.TicketStateDetailed.TicketTypes.Data]?

        public init(type: String? = nil, data: [Intercom.TicketStateDetailed.TicketTypes.Data]? = nil) {
            self.type = type
            self.data = data
        }
    }
}
