public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeammateReference: Hashable, Sendable, JSON.Coded {
        public var type: Intercom.TeammateReference.TypeValue
        public var id: Int64
        public var name: String
        public var email: Coder::Coder.Text<Email::Email.Address>?

        public init(type: Intercom.TeammateReference.TypeValue, id: Int64, name: String, email: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.type = type
            self.id = id
            self.name = name
            self.email = email
        }
    }
}

extension Intercom.TeammateReference.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "admin": .admin
            case "team": .team
            case "bot": .bot
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "admin"
        case .team: "team"
        case .bot: "bot"
        case .other(let value): value
        }
    }
}

extension Intercom.TeammateReference {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case team
        case bot
        case other(String)
    }
}
