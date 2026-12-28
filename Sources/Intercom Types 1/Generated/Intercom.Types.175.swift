public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomActionStarted: Hashable, Sendable, JSON.Coded {
        public var action: Intercom.CustomActionStarted.Action

        public init(action: Intercom.CustomActionStarted.Action) {
            self.action = action
        }
    }
}

extension Intercom.CustomActionStarted {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}
