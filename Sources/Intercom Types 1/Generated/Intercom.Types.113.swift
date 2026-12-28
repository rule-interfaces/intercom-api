public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SalesAgent: Hashable, Sendable, JSON.Coded {
        public var outcome: Intercom.SalesAgent.Outcome?
        public var routingOutcome: String?
        public var collectedData: [String: String]?

        public init(outcome: Intercom.SalesAgent.Outcome? = nil, routingOutcome: String? = nil, collectedData: [String: String]? = nil) {
            self.outcome = outcome
            self.routingOutcome = routingOutcome
            self.collectedData = collectedData
        }
    }
}

extension Intercom.SalesAgent.Outcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "qualified": .qualified
            case "disqualified": .disqualified
            case "product_discovery": .productDiscovery
            case "escalated_to_support": .escalatedToSupport
            case "spam": .spam
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .qualified: "qualified"
        case .disqualified: "disqualified"
        case .productDiscovery: "product_discovery"
        case .escalatedToSupport: "escalated_to_support"
        case .spam: "spam"
        case .other(let value): value
        }
    }
}

extension Intercom.SalesAgent {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case qualified
        case disqualified
        case productDiscovery
        case escalatedToSupport
        case spam
        case other(String)
    }
}
