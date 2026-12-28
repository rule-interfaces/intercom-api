public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FinAgentUser: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var attributes: JSON?

        public init(id: String, name: String? = nil, email: Coder::Coder.Text<Email::Email.Address>? = nil, attributes: JSON? = nil) {
            self.id = id
            self.name = name
            self.email = email
            self.attributes = attributes
        }
    }
}
