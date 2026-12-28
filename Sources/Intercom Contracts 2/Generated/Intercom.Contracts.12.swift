public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts2.Conversations.Stream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            func create(_ request: IntercomContracts2.Conversations.Stream.Token.Request.Create) async throws(Intercom.Failure) -> Intercom.ConversationStreamToken
            func delete(_ query: IntercomContracts2.Conversations.Stream.Token.Request.DeleteQuery) async throws(Intercom.Failure)
        }
    }
}

extension IntercomContracts2.Conversations.Stream.Token: HTTP.Interface {}

extension IntercomContracts2.Conversations.Stream.Token.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "conversations/stream/token"
        HTTP.Body.json(IntercomContracts2.Conversations.Stream.Token.Request.Create.self)
    }
}

extension IntercomContracts2.Conversations.Stream.Token.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "conversations/stream/token"
        HTTP.Query.form(IntercomContracts2.Conversations.Stream.Token.Request.DeleteQuery.self)
    }
}

extension IntercomContracts2.Conversations.Stream.Token {
    public enum Request {}
}

extension IntercomContracts2.Conversations.Stream.Token.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var externalId: String

        public init(externalId: String) {
            self.externalId = externalId
        }
    }
}

extension IntercomContracts2.Conversations.Stream.Token.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var externalId: String

        public init(externalId: String) {
            self.externalId = externalId
        }
    }
}
