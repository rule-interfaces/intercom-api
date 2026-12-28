public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataEventSummary: Hashable, Sendable, JSON.Coded {
        public var events: [Intercom.DataEventSummaryItem?]
        public var type: String?
        public var email: String?
        public var intercomUserId: String?
        public var userId: String?

        public init(events: [Intercom.DataEventSummaryItem?], type: String? = nil, email: String? = nil, intercomUserId: String? = nil, userId: String? = nil) {
            self.events = events
            self.type = type
            self.email = email
            self.intercomUserId = intercomUserId
            self.userId = userId
        }
    }
}
