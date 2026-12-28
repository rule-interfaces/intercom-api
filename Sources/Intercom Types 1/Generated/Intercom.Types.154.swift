public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkedObject: Hashable, Sendable, JSON.Coded {
        public var type: Intercom.LinkedObject.TypeValue?
        public var id: String?
        public var category: Intercom.LinkedObject.Category?

        public init(type: Intercom.LinkedObject.TypeValue? = nil, id: String? = nil, category: Intercom.LinkedObject.Category? = nil) {
            self.type = type
            self.id = id
            self.category = category
        }
    }
}

extension Intercom.LinkedObject.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ticket": .ticket
            case "conversation": .conversation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ticket: "ticket"
        case .conversation: "conversation"
        case .other(let value): value
        }
    }
}

extension Intercom.LinkedObject.Category {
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

extension Intercom.LinkedObject {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ticket
        case conversation
        case other(String)
    }
}

extension Intercom.LinkedObject {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customer
        case backOffice
        case tracker
        case other(String)
    }
}
