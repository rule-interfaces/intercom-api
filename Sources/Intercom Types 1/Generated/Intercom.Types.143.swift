public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TicketPartAuthor: Hashable, Sendable, JSON.Coded {
        public var type: Intercom.TicketPartAuthor.TypeValue?
        public var id: String?
        public var name: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?

        public init(type: Intercom.TicketPartAuthor.TypeValue? = nil, id: String? = nil, name: String? = nil, email: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.type = type
            self.id = id
            self.name = name
            self.email = email
        }
    }
}

extension Intercom.TicketPartAuthor.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "admin": .admin
            case "bot": .bot
            case "team": .team
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "admin"
        case .bot: "bot"
        case .team: "team"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension Intercom.TicketPartAuthor {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case bot
        case team
        case user
        case other(String)
    }
}
