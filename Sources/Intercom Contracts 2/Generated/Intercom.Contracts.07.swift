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
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            func create(conversationId: String, _ request: IntercomContracts2.Conversations.Tags.Request.Create) async throws(Intercom.Failure) -> Intercom.Tag
            func delete(conversationId: String, tagId: String, _ request: IntercomContracts2.Conversations.Tags.Request.Delete) async throws(Intercom.Failure) -> Intercom.Tag
        }
    }
}

extension IntercomContracts2.Conversations.Tags: HTTP.Interface {}

extension IntercomContracts2.Conversations.Tags.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "conversations"
        \.conversationId
        "tags"
        HTTP.Body.json(IntercomContracts2.Conversations.Tags.Request.Create.self)
    }
}

extension IntercomContracts2.Conversations.Tags.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "conversations"
        \.conversationId
        "tags"
        \.tagId
        HTTP.Body.json(IntercomContracts2.Conversations.Tags.Request.Delete.self)
    }
}

extension IntercomContracts2.Conversations.Tags {
    public enum Request {}
}

extension IntercomContracts2.Conversations.Tags.Request {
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

extension IntercomContracts2.Conversations.Tags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var adminId: String

        public init(adminId: String) {
            self.adminId = adminId
        }
    }
}
