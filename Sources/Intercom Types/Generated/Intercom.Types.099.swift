public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TicketList: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var tickets: [Intercom.Ticket?]?
        public var totalCount: Int64?
        public var pages: Intercom.CursorPages?

        public init(type: String? = nil, tickets: [Intercom.Ticket?]? = nil, totalCount: Int64? = nil, pages: Intercom.CursorPages? = nil) {
            self.type = type
            self.tickets = tickets
            self.totalCount = totalCount
            self.pages = pages
        }
    }
}
