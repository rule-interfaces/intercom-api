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

extension IntercomContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Audiences: Audiences.Interface, Sendable {
        public protocol Interface {
            func list(_ query: IntercomContracts1.Audiences.Request.ListQuery) async throws(Intercom.Failure) -> Intercom.AudienceList
            func create(_ request: IntercomContracts1.Audiences.Request.Create) async throws(Intercom.Failure) -> Intercom.Audience
            func get(id: String) async throws(Intercom.Failure) -> Intercom.Audience
            func update(id: String, _ request: IntercomContracts1.Audiences.Request.Update) async throws(Intercom.Failure) -> Intercom.Audience
            func delete(id: String) async throws(Intercom.Failure)
        }
    }
}

extension IntercomContracts1.Audiences: HTTP.Interface {}

extension IntercomContracts1.Audiences.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "audiences"
        HTTP.Query.form(IntercomContracts1.Audiences.Request.ListQuery.self)
    }
}

extension IntercomContracts1.Audiences.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "audiences"
        HTTP.Body.json(IntercomContracts1.Audiences.Request.Create.self)
    }
}

extension IntercomContracts1.Audiences.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "audiences"
        \.id
    }
}

extension IntercomContracts1.Audiences.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "audiences"
        \.id
        HTTP.Body.json(IntercomContracts1.Audiences.Request.Update.self)
    }
}

extension IntercomContracts1.Audiences.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "audiences"
        \.id
    }
}

extension IntercomContracts1.Audiences {
    public enum Request {}
}

extension IntercomContracts1.Audiences.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension IntercomContracts1.Audiences.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var predicates: [Intercom.Predicate]?
        public var rolePredicates: [Intercom.Predicate]?

        public init(name: String, predicates: [Intercom.Predicate]? = nil, rolePredicates: [Intercom.Predicate]? = nil) {
            self.name = name
            self.predicates = predicates
            self.rolePredicates = rolePredicates
        }
    }
}

extension IntercomContracts1.Audiences.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var predicates: [Intercom.Predicate]?
        public var rolePredicates: [Intercom.Predicate]?

        public init(name: String? = nil, predicates: [Intercom.Predicate]? = nil, rolePredicates: [Intercom.Predicate]? = nil) {
            self.name = name
            self.predicates = predicates
            self.rolePredicates = rolePredicates
        }
    }
}
