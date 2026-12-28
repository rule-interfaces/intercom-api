public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationContacts: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var contacts: [Intercom.ContactReference]?

        public init(type: String? = nil, contacts: [Intercom.ContactReference]? = nil) {
            self.type = type
            self.contacts = contacts
        }
    }
}
