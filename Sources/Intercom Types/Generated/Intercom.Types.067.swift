public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HandlingEventList: Hashable, Sendable, JSON.Coded {
        public var handlingEvents: [Intercom.HandlingEvent]?

        public init(handlingEvents: [Intercom.HandlingEvent]? = nil) {
            self.handlingEvents = handlingEvents
        }
    }
}
