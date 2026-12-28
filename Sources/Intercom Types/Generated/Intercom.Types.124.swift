public import Coder
public import IETF_RFC_3339
public import Intercom_Types_1
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HandlingEvent: Hashable, Sendable, JSON.Coded {
        public var teammate: Intercom.TeammateReference
        public var type: Intercom.HandlingEvent.TypeValue
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var reason: String?

        public init(teammate: Intercom.TeammateReference, type: Intercom.HandlingEvent.TypeValue, timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, reason: String? = nil) {
            self.teammate = teammate
            self.type = type
            self.timestamp = timestamp
            self.reason = reason
        }
    }
}

extension Intercom.HandlingEvent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "paused": .paused
            case "resumed": .resumed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .paused: "paused"
        case .resumed: "resumed"
        case .other(let value): value
        }
    }
}

extension Intercom.HandlingEvent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case paused
        case resumed
        case other(String)
    }
}
