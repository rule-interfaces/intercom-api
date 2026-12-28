public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationScorecardEvaluator: Hashable, Sendable, JSON.Coded {
        public var evaluatorId: String?
        public var name: String?
        public var result: Intercom.ConversationScorecardEvaluator.Result?

        public init(evaluatorId: String? = nil, name: String? = nil, result: Intercom.ConversationScorecardEvaluator.Result? = nil) {
            self.evaluatorId = evaluatorId
            self.name = name
            self.result = result
        }
    }
}

extension Intercom.ConversationScorecardEvaluator {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var value: String?
        public var valueLabel: String?
        public var source: String?
        public var reasoning: String?
        public var reasons: [Intercom.ConversationScorecardEvaluatorReason]?
        public var otherText: String?

        public init(
            value: String? = nil,
            valueLabel: String? = nil,
            source: String? = nil,
            reasoning: String? = nil,
            reasons: [Intercom.ConversationScorecardEvaluatorReason]? = nil,
            otherText: String? = nil
        ) {
            self.value = value
            self.valueLabel = valueLabel
            self.source = source
            self.reasoning = reasoning
            self.reasons = reasons
            self.otherText = otherText
        }
    }
}
