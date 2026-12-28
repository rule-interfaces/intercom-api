public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateConversationAttributeOptionRequest: Hashable, Sendable, JSON.Coded {
        public var label: String

        public init(label: String) {
            self.label = label
        }
    }
}
