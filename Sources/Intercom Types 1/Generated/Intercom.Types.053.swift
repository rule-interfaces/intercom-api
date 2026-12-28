public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RatedConversation: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var conversationId: String?
        public var rating: Int64?
        public var remark: String?
        public var createdAt: Int64?
        public var updatedAt: Int64?
        public var customer: Intercom.RatedConversation.Customer?
        public var teammate: Intercom.RatedConversation.Teammate?

        public init(
            type: String? = nil,
            conversationId: String? = nil,
            rating: Int64? = nil,
            remark: String? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil,
            customer: Intercom.RatedConversation.Customer? = nil,
            teammate: Intercom.RatedConversation.Teammate? = nil
        ) {
            self.type = type
            self.conversationId = conversationId
            self.rating = rating
            self.remark = remark
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.customer = customer
            self.teammate = teammate
        }
    }
}

extension Intercom.RatedConversation.Customer.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "lead": .lead
            case "visitor": .visitor
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .lead: "lead"
        case .visitor: "visitor"
        case .other(let value): value
        }
    }
}

extension Intercom.RatedConversation.Customer {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case lead
        case visitor
        case other(String)
    }
}

extension Intercom.RatedConversation.Teammate.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "admin": .admin
            case "bot": .bot
            case "workflow": .workflow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "admin"
        case .bot: "bot"
        case .workflow: "workflow"
        case .other(let value): value
        }
    }
}

extension Intercom.RatedConversation.Teammate {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case bot
        case workflow
        case other(String)
    }
}

extension Intercom.RatedConversation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Customer: Hashable, Sendable, JSON.Coded {
        public var type: Intercom.RatedConversation.Customer.TypeValue?
        public var id: String?

        public init(type: Intercom.RatedConversation.Customer.TypeValue? = nil, id: String? = nil) {
            self.type = type
            self.id = id
        }
    }
}

extension Intercom.RatedConversation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Teammate: Hashable, Sendable, JSON.Coded {
        public var type: Intercom.RatedConversation.Teammate.TypeValue?
        public var id: String?

        public init(type: Intercom.RatedConversation.Teammate.TypeValue? = nil, id: String? = nil) {
            self.type = type
            self.id = id
        }
    }
}
