public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts2.Conversations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Customers: Customers.Interface, Sendable {
        public protocol Interface {
            func create(conversationId: String, _ request: IntercomContracts2.Conversations.Customers.Request.Create) async throws(Intercom.Failure) -> Intercom.ConversationParticipantsResponse
            func delete(
                conversationId: String,
                contactId: String,
                _ request: IntercomContracts2.Conversations.Customers.Request.Delete
            ) async throws(Intercom.Failure) -> Intercom.ConversationParticipantsResponse
        }
    }
}

extension IntercomContracts2.Conversations.Customers: HTTP.Interface {}

extension IntercomContracts2.Conversations.Customers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "conversations"
        \.conversationId
        "customers"
        HTTP.Body.json(IntercomContracts2.Conversations.Customers.Request.Create.self)
    }
}

extension IntercomContracts2.Conversations.Customers.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "conversations"
        \.conversationId
        "customers"
        \.contactId
        HTTP.Body.json(IntercomContracts2.Conversations.Customers.Request.Delete.self)
    }
}

extension IntercomContracts2.Conversations.Customers {
    public enum Request {}
}

extension IntercomContracts2.Conversations.Customers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var adminId: String?
        public var intercomUserId: String?
        public var userId: String?
        public var email: String?
        public var customer: Intercom.CustomerRequest?

        public init(adminId: String? = nil, intercomUserId: String? = nil, userId: String? = nil, email: String? = nil, customer: Intercom.CustomerRequest? = nil) {
            self.adminId = adminId
            self.intercomUserId = intercomUserId
            self.userId = userId
            self.email = email
            self.customer = customer
        }
    }
}

extension IntercomContracts2.Conversations.Customers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var adminId: String

        public init(adminId: String) {
            self.adminId = adminId
        }
    }
}
