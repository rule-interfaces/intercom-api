public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationAttributeUpdatedByAdmin: Hashable, Sendable, JSON.Coded {
        public var attribute: Intercom.ConversationAttributeUpdatedByAdmin.Attribute
        public var value: Intercom.ConversationAttributeUpdatedByAdmin.Value?

        public init(attribute: Intercom.ConversationAttributeUpdatedByAdmin.Attribute, value: Intercom.ConversationAttributeUpdatedByAdmin.Value? = nil) {
            self.attribute = attribute
            self.value = value
        }
    }
}

extension Intercom.ConversationAttributeUpdatedByAdmin {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attribute: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension Intercom.ConversationAttributeUpdatedByAdmin {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var previous: String?

        public init(name: String? = nil, previous: String? = nil) {
            self.name = name
            self.previous = previous
        }
    }
}
