public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MergeHistoryItem: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var sourceContactId: String?
        public var sourceContactRole: Intercom.MergeHistoryItem.SourceContactRole?
        public var mergedAt: Int64?

        public init(type: String? = nil, sourceContactId: String? = nil, sourceContactRole: Intercom.MergeHistoryItem.SourceContactRole? = nil, mergedAt: Int64? = nil) {
            self.type = type
            self.sourceContactId = sourceContactId
            self.sourceContactRole = sourceContactRole
            self.mergedAt = mergedAt
        }
    }
}

extension Intercom.MergeHistoryItem.SourceContactRole {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "lead": .lead
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lead: "lead"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension Intercom.MergeHistoryItem {
    public enum SourceContactRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lead
        case user
        case other(String)
    }
}
