public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationDeleted: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var object: Intercom.ConversationDeleted.Object?
        public var deleted: Bool?

        public init(id: String? = nil, object: Intercom.ConversationDeleted.Object? = nil, deleted: Bool? = nil) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}

extension Intercom.ConversationDeleted.Object {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "conversation": .conversation
            case "ticket": .ticket
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .conversation: "conversation"
        case .ticket: "ticket"
        case .other(let value): value
        }
    }
}

extension Intercom.ConversationDeleted {
    public enum Object: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case conversation
        case ticket
        case other(String)
    }
}
