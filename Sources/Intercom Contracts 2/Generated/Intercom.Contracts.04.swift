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

extension IntercomContracts2.ContentSnippets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            func create(contentSnippetId: String, _ request: IntercomContracts2.ContentSnippets.Tags.Request.Create) async throws(Intercom.Failure) -> Intercom.Tag
            func delete(contentSnippetId: String, id: String, _ query: IntercomContracts2.ContentSnippets.Tags.Request.DeleteQuery) async throws(Intercom.Failure) -> Intercom.Tag
        }
    }
}

extension IntercomContracts2.ContentSnippets.Tags: HTTP.Interface {}

extension IntercomContracts2.ContentSnippets.Tags.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "content_snippets"
        \.contentSnippetId
        "tags"
        HTTP.Body.json(IntercomContracts2.ContentSnippets.Tags.Request.Create.self)
    }
}

extension IntercomContracts2.ContentSnippets.Tags.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "content_snippets"
        \.contentSnippetId
        "tags"
        \.id
        HTTP.Query.form(IntercomContracts2.ContentSnippets.Tags.Request.DeleteQuery.self)
    }
}

extension IntercomContracts2.ContentSnippets.Tags {
    public enum Request {}
}

extension IntercomContracts2.ContentSnippets.Tags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var adminId: String?

        public init(id: String, adminId: String? = nil) {
            self.id = id
            self.adminId = adminId
        }
    }
}

extension IntercomContracts2.ContentSnippets.Tags.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var adminId: String?

        public init(adminId: String? = nil) {
            self.adminId = adminId
        }
    }
}
