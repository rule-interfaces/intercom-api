public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomActionFinished: Hashable, Sendable, JSON.Coded {
        public var action: Intercom.CustomActionFinished.Action

        public init(action: Intercom.CustomActionFinished.Action) {
            self.action = action
        }
    }
}

extension Intercom.CustomActionFinished.Action.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "success": .success
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "success"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Intercom.CustomActionFinished.Action {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case failed
        case other(String)
    }
}

extension Intercom.CustomActionFinished {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var result: Intercom.CustomActionFinished.Action.Result?

        public init(name: String? = nil, result: Intercom.CustomActionFinished.Action.Result? = nil) {
            self.name = name
            self.result = result
        }
    }
}
