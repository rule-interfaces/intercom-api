public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationScorecardSubmittedBy: Hashable, Sendable, JSON.Coded {
        public var type: Intercom.ConversationScorecardSubmittedBy.TypeValue?
        public var adminId: String?

        public init(type: Intercom.ConversationScorecardSubmittedBy.TypeValue? = nil, adminId: String? = nil) {
            self.type = type
            self.adminId = adminId
        }
    }
}

extension Intercom.ConversationScorecardSubmittedBy.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ai": .ai
            case "admin": .admin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ai: "ai"
        case .admin: "admin"
        case .other(let value): value
        }
    }
}

extension Intercom.ConversationScorecardSubmittedBy {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ai
        case admin
        case other(String)
    }
}
