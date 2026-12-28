public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationAttributeOption: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var label: String?
        public var archived: Bool?

        public init(id: String? = nil, label: String? = nil, archived: Bool? = nil) {
            self.id = id
            self.label = label
            self.archived = archived
        }
    }
}
