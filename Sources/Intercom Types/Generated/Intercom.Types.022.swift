public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FinAgentConversationMetadata: Hashable, Sendable, JSON.Coded {
        public var history: [Intercom.FinAgentMessage]?
        public var attributes: JSON?

        public init(history: [Intercom.FinAgentMessage]? = nil, attributes: JSON? = nil) {
            self.history = history
            self.attributes = attributes
        }
    }
}
