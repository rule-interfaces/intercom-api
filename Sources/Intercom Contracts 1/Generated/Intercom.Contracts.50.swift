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

extension IntercomContracts1.InternalArticles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            func create(internalArticleId: Int64, _ request: IntercomContracts1.InternalArticles.Tags.Request.Create) async throws(Intercom.Failure) -> Intercom.Tag
            func delete(internalArticleId: Int64, id: String, _ query: IntercomContracts1.InternalArticles.Tags.Request.DeleteQuery) async throws(Intercom.Failure) -> Intercom.Tag
        }
    }
}

extension IntercomContracts1.InternalArticles.Tags: HTTP.Interface {}

extension IntercomContracts1.InternalArticles.Tags.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "internal_articles"
        \.internalArticleId
        "tags"
        HTTP.Body.json(IntercomContracts1.InternalArticles.Tags.Request.Create.self)
    }
}

extension IntercomContracts1.InternalArticles.Tags.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "internal_articles"
        \.internalArticleId
        "tags"
        \.id
        HTTP.Query.form(IntercomContracts1.InternalArticles.Tags.Request.DeleteQuery.self)
    }
}

extension IntercomContracts1.InternalArticles.Tags {
    public enum Request {}
}

extension IntercomContracts1.InternalArticles.Tags.Request {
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

extension IntercomContracts1.InternalArticles.Tags.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var adminId: String?

        public init(adminId: String? = nil) {
            self.adminId = adminId
        }
    }
}
