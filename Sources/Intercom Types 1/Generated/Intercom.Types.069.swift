public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recipient: Hashable, Sendable, JSON.Coded {
        public var type: Intercom.Recipient.TypeValue
        public var id: String

        public init(type: Intercom.Recipient.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}

extension Intercom.Recipient.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "lead": .lead
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .lead: "lead"
        case .other(let value): value
        }
    }
}

extension Intercom.Recipient {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case lead
        case other(String)
    }
}
