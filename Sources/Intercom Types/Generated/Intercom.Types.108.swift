public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MergePreviewAllowed: Hashable, Sendable, JSON.Coded {
        public let allowed: Intercom.MergePreviewAllowed.Allowed
        public var summary: Intercom.MergePreviewSummary

        public init(summary: Intercom.MergePreviewSummary) {
            self.summary = summary
            self.allowed = .`true`
        }

        private init(allowed: Intercom.MergePreviewAllowed.Allowed, summary: Intercom.MergePreviewSummary) {
            self.allowed = allowed
            self.summary = summary
        }
    }
}

extension Intercom.MergePreviewAllowed.Allowed {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension Intercom.MergePreviewAllowed {
    public enum Allowed: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
