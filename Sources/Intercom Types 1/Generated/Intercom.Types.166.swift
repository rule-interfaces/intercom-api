public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationPartAuthor: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var name: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var fromAiAgent: Bool?
        public var isAiAnswer: Bool?

        public init(type: String? = nil, id: String? = nil, name: String? = nil, email: Coder::Coder.Text<Email::Email.Address>? = nil, fromAiAgent: Bool? = nil, isAiAnswer: Bool? = nil) {
            self.type = type
            self.id = id
            self.name = name
            self.email = email
            self.fromAiAgent = fromAiAgent
            self.isAiAnswer = isAiAnswer
        }
    }
}
