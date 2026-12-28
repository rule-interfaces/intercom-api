public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TriggerProcedureResponse: Hashable, Sendable, JSON.Coded {
        public var status: String?
        public var conversationId: String?
        public var procedureId: String?
        public var finSkillId: String?

        public init(status: String? = nil, conversationId: String? = nil, procedureId: String? = nil, finSkillId: String? = nil) {
            self.status = status
            self.conversationId = conversationId
            self.procedureId = procedureId
            self.finSkillId = finSkillId
        }
    }
}
