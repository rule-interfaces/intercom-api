public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TicketParts: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var ticketParts: [Intercom.TicketPart]?
        public var totalCount: Int64?

        public init(type: String? = nil, ticketParts: [Intercom.TicketPart]? = nil, totalCount: Int64? = nil) {
            self.type = type
            self.ticketParts = ticketParts
            self.totalCount = totalCount
        }
    }
}
