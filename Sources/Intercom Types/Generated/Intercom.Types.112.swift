public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationRating: Hashable, Sendable, JSON.Coded {
        public var rating: Int64?
        public var remark: String?
        public var createdAt: Int64?
        public var updatedAt: Int64?
        public var contact: Intercom.ContactReference?
        public var teammate: Intercom.ConversationRating.Teammate?

        public init(
            rating: Int64? = nil,
            remark: String? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil,
            contact: Intercom.ContactReference? = nil,
            teammate: Intercom.ConversationRating.Teammate? = nil
        ) {
            self.rating = rating
            self.remark = remark
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.contact = contact
            self.teammate = teammate
        }
    }
}

extension Intercom.ConversationRating.Teammate.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "admin": .admin
            case "team": .team
            case "bot": .bot
            case "workflow": .workflow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "admin"
        case .team: "team"
        case .bot: "bot"
        case .workflow: "workflow"
        case .other(let value): value
        }
    }
}

extension Intercom.ConversationRating.Teammate {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case team
        case bot
        case workflow
        case other(String)
    }
}

extension Intercom.ConversationRating {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Teammate: Hashable, Sendable, JSON.Coded {
        public var type: Intercom.ConversationRating.Teammate.TypeValue?
        public var id: String?

        public init(type: Intercom.ConversationRating.Teammate.TypeValue? = nil, id: String? = nil) {
            self.type = type
            self.id = id
        }
    }
}
