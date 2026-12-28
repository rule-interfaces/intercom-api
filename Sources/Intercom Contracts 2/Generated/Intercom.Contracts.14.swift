public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts2.Conversations.Attributes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Options: Options.Interface, Sendable {
        public protocol Interface {
            func create(id: Int64, _ request: IntercomContracts2.Conversations.Attributes.Options.Request.Create) async throws(Intercom.Failure) -> Intercom.ConversationAttribute
            func update(id: Int64, optionId: String, _ request: IntercomContracts2.Conversations.Attributes.Options.Request.Update) async throws(Intercom.Failure) -> Intercom.ConversationAttribute
            func delete(id: Int64, optionId: String) async throws(Intercom.Failure) -> Intercom.ConversationAttribute
        }
    }
}

extension IntercomContracts2.Conversations.Attributes.Options: HTTP.Interface {}

extension IntercomContracts2.Conversations.Attributes.Options.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "conversations/attributes"
        \.id
        "options"
        HTTP.Body.json(IntercomContracts2.Conversations.Attributes.Options.Request.Create.self)
    }
}

extension IntercomContracts2.Conversations.Attributes.Options.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "conversations/attributes"
        \.id
        "options"
        \.optionId
        HTTP.Body.json(IntercomContracts2.Conversations.Attributes.Options.Request.Update.self)
    }
}

extension IntercomContracts2.Conversations.Attributes.Options.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "conversations/attributes"
        \.id
        "options"
        \.optionId
    }
}

extension IntercomContracts2.Conversations.Attributes.Options {
    public enum Request {}
}

extension IntercomContracts2.Conversations.Attributes.Options.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var label: String

        public init(label: String) {
            self.label = label
        }
    }
}

extension IntercomContracts2.Conversations.Attributes.Options.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var label: String

        public init(label: String) {
            self.label = label
        }
    }
}
