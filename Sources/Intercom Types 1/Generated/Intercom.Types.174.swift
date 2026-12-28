public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationAttributeUpdatedByUser: Hashable, Sendable, JSON.Coded {
        public var attribute: Intercom.ConversationAttributeUpdatedByUser.Attribute
        public var value: Intercom.ConversationAttributeUpdatedByUser.Value?

        public init(attribute: Intercom.ConversationAttributeUpdatedByUser.Attribute, value: Intercom.ConversationAttributeUpdatedByUser.Value? = nil) {
            self.attribute = attribute
            self.value = value
        }
    }
}

extension Intercom.ConversationAttributeUpdatedByUser {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attribute: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension Intercom.ConversationAttributeUpdatedByUser {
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
