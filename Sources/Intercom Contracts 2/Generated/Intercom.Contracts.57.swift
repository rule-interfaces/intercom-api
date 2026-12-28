public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts2.Tickets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            func create(ticketId: String, _ request: IntercomContracts2.Tickets.Tags.Request.Create) async throws(Intercom.Failure) -> Intercom.Tag
            func delete(ticketId: String, tagId: String, _ request: IntercomContracts2.Tickets.Tags.Request.Delete) async throws(Intercom.Failure) -> Intercom.Tag
        }
    }
}

extension IntercomContracts2.Tickets.Tags: HTTP.Interface {}

extension IntercomContracts2.Tickets.Tags.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "tickets"
        \.ticketId
        "tags"
        HTTP.Body.json(IntercomContracts2.Tickets.Tags.Request.Create.self)
    }
}

extension IntercomContracts2.Tickets.Tags.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "tickets"
        \.ticketId
        "tags"
        \.tagId
        HTTP.Body.json(IntercomContracts2.Tickets.Tags.Request.Delete.self)
    }
}

extension IntercomContracts2.Tickets.Tags {
    public enum Request {}
}

extension IntercomContracts2.Tickets.Tags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var adminId: String

        public init(id: String, adminId: String) {
            self.id = id
            self.adminId = adminId
        }
    }
}

extension IntercomContracts2.Tickets.Tags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var adminId: String

        public init(adminId: String) {
            self.adminId = adminId
        }
    }
}
