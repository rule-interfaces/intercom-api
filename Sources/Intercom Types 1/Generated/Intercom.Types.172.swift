public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationAttributeUpdatedByWorkflow: Hashable, Sendable, JSON.Coded {
        public var workflow: Intercom.ConversationAttributeUpdatedByWorkflow.Workflow
        public var attribute: Intercom.ConversationAttributeUpdatedByWorkflow.Attribute
        public var value: Intercom.ConversationAttributeUpdatedByWorkflow.Value?

        public init(
            workflow: Intercom.ConversationAttributeUpdatedByWorkflow.Workflow,
            attribute: Intercom.ConversationAttributeUpdatedByWorkflow.Attribute,
            value: Intercom.ConversationAttributeUpdatedByWorkflow.Value? = nil
        ) {
            self.workflow = workflow
            self.attribute = attribute
            self.value = value
        }
    }
}

extension Intercom.ConversationAttributeUpdatedByWorkflow {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Workflow: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension Intercom.ConversationAttributeUpdatedByWorkflow {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attribute: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension Intercom.ConversationAttributeUpdatedByWorkflow {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}
