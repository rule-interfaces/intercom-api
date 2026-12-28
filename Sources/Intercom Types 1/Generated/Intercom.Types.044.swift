public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationParticipantsResponse: Hashable, Sendable, JSON.Coded {
        public var customers: [Intercom.ConversationParticipantsResponse.Customers]

        public init(customers: [Intercom.ConversationParticipantsResponse.Customers]) {
            self.customers = customers
        }
    }
}

extension Intercom.ConversationParticipantsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Customers: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String

        public init(type: String, id: String) {
            self.type = type
            self.id = id
        }
    }
}
