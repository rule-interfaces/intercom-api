public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SlaRuleList: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var data: [Intercom.SlaRule]?

        public init(type: String? = nil, data: [Intercom.SlaRule]? = nil) {
            self.type = type
            self.data = data
        }
    }
}
