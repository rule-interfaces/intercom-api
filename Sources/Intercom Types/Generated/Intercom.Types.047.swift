public import Intercom_Types_1
public import JSON

extension Intercom {
    public enum MergePreviewResponse: Hashable, Sendable, JSON.Coded {
        indirect case mergePreviewAllowed(Intercom.MergePreviewAllowed)
        indirect case mergePreviewBlocked(Intercom.MergePreviewBlocked)
        case other(JSON)
    }
}

extension Intercom.MergePreviewResponse {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["allowed"] == .bool(true) { return .mergePreviewAllowed(try Intercom.MergePreviewAllowed.coder.parse(json: json)) }
                if json.isObject && json["allowed"] == .bool(false) { return .mergePreviewBlocked(try Intercom.MergePreviewBlocked.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .mergePreviewAllowed(let value): try Intercom.MergePreviewAllowed.coder.json(value)
                case .mergePreviewBlocked(let value): try Intercom.MergePreviewBlocked.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
