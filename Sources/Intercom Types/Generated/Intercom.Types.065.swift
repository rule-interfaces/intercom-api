public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationAttributeList: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var data: [Intercom.ConversationAttribute]?

        public init(type: String? = nil, data: [Intercom.ConversationAttribute]? = nil) {
            self.type = type
            self.data = data
        }
    }
}
