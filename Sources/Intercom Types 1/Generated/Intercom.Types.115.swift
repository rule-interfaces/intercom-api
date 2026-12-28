public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationMonitorEvaluation: Hashable, Sendable, JSON.Coded {
        public var monitorId: String?
        public var monitorName: String?
        public var monitorType: String?
        public var result: String?
        public var explanation: String?
        public var evaluatedAt: Int64?

        public init(monitorId: String? = nil, monitorName: String? = nil, monitorType: String? = nil, result: String? = nil, explanation: String? = nil, evaluatedAt: Int64? = nil) {
            self.monitorId = monitorId
            self.monitorName = monitorName
            self.monitorType = monitorType
            self.result = result
            self.explanation = explanation
            self.evaluatedAt = evaluatedAt
        }
    }
}
