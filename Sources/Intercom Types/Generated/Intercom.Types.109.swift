public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MergePreviewBlocked: Hashable, Sendable, JSON.Coded {
        public let allowed: Intercom.MergePreviewBlocked.Allowed
        public var reasons: [Intercom.MergePreviewReason]

        public init(reasons: [Intercom.MergePreviewReason]) {
            self.reasons = reasons
            self.allowed = .`false`
        }

        private init(allowed: Intercom.MergePreviewBlocked.Allowed, reasons: [Intercom.MergePreviewReason]) {
            self.allowed = allowed
            self.reasons = reasons
        }
    }
}

extension Intercom.MergePreviewBlocked.Allowed {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(false) else { throw .typeMismatch(expected: "false", got: "another value") }
                return .`false`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(false) }
        )
    }
}

extension Intercom.MergePreviewBlocked {
    public enum Allowed: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}
