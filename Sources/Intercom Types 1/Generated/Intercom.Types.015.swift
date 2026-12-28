public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FinAgentAttributeErrors: Hashable, Sendable, JSON.Coded {
        public var user: Intercom.FinAgentAttributeErrors.User?
        public var conversation: Intercom.FinAgentAttributeErrors.Conversation?

        public init(user: Intercom.FinAgentAttributeErrors.User? = nil, conversation: Intercom.FinAgentAttributeErrors.Conversation? = nil) {
            self.user = user
            self.conversation = conversation
        }
    }
}

extension Intercom.FinAgentAttributeErrors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var attributes: [String: String]?

        public init(attributes: [String: String]? = nil) {
            self.attributes = attributes
        }
    }
}

extension Intercom.FinAgentAttributeErrors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conversation: Hashable, Sendable, JSON.Coded {
        public var attributes: [String: String]?

        public init(attributes: [String: String]? = nil) {
            self.attributes = attributes
        }
    }
}
