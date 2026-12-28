public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TicketState: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var category: Intercom.TicketState.Category?
        public var internalLabel: String?
        public var externalLabel: String?

        public init(type: String? = nil, id: String? = nil, category: Intercom.TicketState.Category? = nil, internalLabel: String? = nil, externalLabel: String? = nil) {
            self.type = type
            self.id = id
            self.category = category
            self.internalLabel = internalLabel
            self.externalLabel = externalLabel
        }
    }
}

extension Intercom.TicketState.Category {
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

extension Intercom.TicketState {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case submitted
        case inProgress
        case waitingOnCustomer
        case resolved
        case other(String)
    }
}
