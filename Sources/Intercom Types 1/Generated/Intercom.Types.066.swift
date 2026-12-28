public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommerceProductEventResponse: Hashable, Sendable, JSON.Coded {
        public var orderId: String?
        public var eventId: Int64?

        public init(orderId: String? = nil, eventId: Int64? = nil) {
            self.orderId = orderId
            self.eventId = eventId
        }
    }
}
