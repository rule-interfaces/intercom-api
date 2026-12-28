public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SlaApplied: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var slaName: String?
        public var slaStatus: Intercom.SlaApplied.SlaStatus?

        public init(type: String? = nil, slaName: String? = nil, slaStatus: Intercom.SlaApplied.SlaStatus? = nil) {
            self.type = type
            self.slaName = slaName
            self.slaStatus = slaStatus
        }
    }
}

extension Intercom.SlaApplied.SlaStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "hit": .hit
            case "missed": .missed
            case "canceled": .canceled
            case "active": .active
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hit: "hit"
        case .missed: "missed"
        case .canceled: "canceled"
        case .active: "active"
        case .other(let value): value
        }
    }
}

extension Intercom.SlaApplied {
    public enum SlaStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hit
        case missed
        case canceled
        case active
        case other(String)
    }
}
