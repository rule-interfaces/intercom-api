public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MergePreviewAttributeChange: Hashable, Sendable, JSON.Coded {
        public var field: String?
        public var outcome: Intercom.MergePreviewAttributeChange.Outcome?
        public var fromValue: JSON?
        public var intoValue: JSON?
        public var newIntoValue: JSON?

        public init(field: String? = nil, outcome: Intercom.MergePreviewAttributeChange.Outcome? = nil, fromValue: JSON? = nil, intoValue: JSON? = nil, newIntoValue: JSON? = nil) {
            self.field = field
            self.outcome = outcome
            self.fromValue = fromValue
            self.intoValue = intoValue
            self.newIntoValue = newIntoValue
        }
    }
}

extension Intercom.MergePreviewAttributeChange.Outcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "adopted": .adopted
            case "discarded": .discarded
            case "merged": .merged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adopted: "adopted"
        case .discarded: "discarded"
        case .merged: "merged"
        case .other(let value): value
        }
    }
}

extension Intercom.MergePreviewAttributeChange {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adopted
        case discarded
        case merged
        case other(String)
    }
}
