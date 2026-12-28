public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwayStatusReason: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var label: String?
        public var emoji: String?
        public var order: Int64?
        public var deleted: Bool?
        public var associatedToPhoneStatus: Intercom.AwayStatusReason.AssociatedToPhoneStatus?

        public init(
            type: String? = nil,
            id: String? = nil,
            label: String? = nil,
            emoji: String? = nil,
            order: Int64? = nil,
            deleted: Bool? = nil,
            associatedToPhoneStatus: Intercom.AwayStatusReason.AssociatedToPhoneStatus? = nil
        ) {
            self.type = type
            self.id = id
            self.label = label
            self.emoji = emoji
            self.order = order
            self.deleted = deleted
            self.associatedToPhoneStatus = associatedToPhoneStatus
        }
    }
}

extension Intercom.AwayStatusReason.AssociatedToPhoneStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "wrap_up": .wrapUp
            case "on_a_call": .onACall
            case "coaching": .coaching
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .wrapUp: "wrap_up"
        case .onACall: "on_a_call"
        case .coaching: "coaching"
        case .other(let value): value
        }
    }
}

extension Intercom.AwayStatusReason {
    public enum AssociatedToPhoneStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case wrapUp
        case onACall
        case coaching
        case other(String)
    }
}
