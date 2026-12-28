public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts1.Articles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            func create(articleId: Int64, _ request: IntercomContracts1.Articles.Tags.Request.Create) async throws(Intercom.Failure) -> Intercom.Tag
            func delete(articleId: Int64, id: String) async throws(Intercom.Failure) -> Intercom.Tag
        }
    }
}

extension IntercomContracts1.Articles.Tags: HTTP.Interface {}

extension IntercomContracts1.Articles.Tags.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "articles"
        \.articleId
        "tags"
        HTTP.Body.json(IntercomContracts1.Articles.Tags.Request.Create.self)
    }
}

extension IntercomContracts1.Articles.Tags.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "articles"
        \.articleId
        "tags"
        \.id
    }
}

extension IntercomContracts1.Articles.Tags {
    public enum Request {}
}

extension IntercomContracts1.Articles.Tags.Request {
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
