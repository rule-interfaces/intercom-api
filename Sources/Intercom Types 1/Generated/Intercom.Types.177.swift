public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OperatorWorkflowEvent: Hashable, Sendable, JSON.Coded {
        public var workflow: Intercom.OperatorWorkflowEvent.Workflow
        public var event: Intercom.OperatorWorkflowEvent.Event

        public init(workflow: Intercom.OperatorWorkflowEvent.Workflow, event: Intercom.OperatorWorkflowEvent.Event) {
            self.workflow = workflow
            self.event = event
        }
    }
}

extension Intercom.OperatorWorkflowEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Workflow: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension Intercom.OperatorWorkflowEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Event: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var result: String?

        public init(type: String? = nil, result: String? = nil) {
            self.type = type
            self.result = result
        }
    }
}
