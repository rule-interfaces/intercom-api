public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SideConversationSummary: Hashable, Sendable, JSON.Coded {
        public var sideConversationId: String?
        public var conversationParts: [Intercom.ConversationPart]?
        public var totalCount: Int64?

        public init(sideConversationId: String? = nil, conversationParts: [Intercom.ConversationPart]? = nil, totalCount: Int64? = nil) {
            self.sideConversationId = sideConversationId
            self.conversationParts = conversationParts
            self.totalCount = totalCount
        }
    }
}
