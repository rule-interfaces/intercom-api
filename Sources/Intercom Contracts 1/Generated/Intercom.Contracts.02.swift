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
import JSON

extension IntercomContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Macros: Macros.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Intercom.Failure) -> Intercom.Macro?
            func get(_ query: IntercomContracts1.Macros.Request.GetQuery) async throws(Intercom.Failure) -> Intercom.MacroList
        }
    }
}

extension IntercomContracts1.Macros: HTTP.Interface {}

extension IntercomContracts1.Macros.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "macros"
        \.id
    }
}

extension IntercomContracts1.Macros.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "macros"
        HTTP.Query.form(IntercomContracts1.Macros.Request.GetQuery.self)
    }
}

extension IntercomContracts1.Macros {
    public enum Request {}
}

extension IntercomContracts1.Macros.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var startingAfter: String?
        public var updatedSince: Int64?

        public init(perPage: Int64? = nil, startingAfter: String? = nil, updatedSince: Int64? = nil) {
            self.perPage = perPage
            self.startingAfter = startingAfter
            self.updatedSince = updatedSince
        }
    }
}
