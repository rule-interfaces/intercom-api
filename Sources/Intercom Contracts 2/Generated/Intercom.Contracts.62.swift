public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts2.Visitors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Convert: Convert.Interface, Sendable {
        public protocol Interface {
            func create(_ request: IntercomContracts2.Visitors.Convert.Request.Create) async throws(Intercom.Failure) -> Intercom.Contact
        }
    }
}

extension IntercomContracts2.Visitors.Convert: HTTP.Interface {}

extension IntercomContracts2.Visitors.Convert.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "visitors/convert"
        HTTP.Body.json(IntercomContracts2.Visitors.Convert.Request.Create.self)
    }
}

extension IntercomContracts2.Visitors.Convert {
    public enum Request {}
}

extension IntercomContracts2.Visitors.Convert.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var visitor: IntercomContracts2.Visitors.Convert.Request.Create.Visitor
        public var user: IntercomContracts2.Visitors.Convert.Request.Create.User?

        public init(type: String, visitor: IntercomContracts2.Visitors.Convert.Request.Create.Visitor, user: IntercomContracts2.Visitors.Convert.Request.Create.User? = nil) {
            self.type = type
            self.visitor = visitor
            self.user = user
        }
    }
}

extension IntercomContracts2.Visitors.Convert.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var userId: String?
        public var email: String?

        public init(id: String? = nil, userId: String? = nil, email: String? = nil) {
            self.id = id
            self.userId = userId
            self.email = email
        }
    }
}

extension IntercomContracts2.Visitors.Convert.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Visitor: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var userId: String?
        public var email: String?

        public init(id: String? = nil, userId: String? = nil, email: String? = nil) {
            self.id = id
            self.userId = userId
            self.email = email
        }
    }
}
