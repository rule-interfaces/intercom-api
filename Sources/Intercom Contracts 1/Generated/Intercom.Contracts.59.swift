public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Interface
import JSON

extension IntercomContracts1.Companies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func create(_ query: IntercomContracts1.Companies.List.Request.CreateQuery) async throws(Intercom.Failure) -> Intercom.CompanyList
        }
    }
}

extension IntercomContracts1.Companies.List: HTTP.Interface {}

extension IntercomContracts1.Companies.List.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "companies/list"
        HTTP.Query.form(IntercomContracts1.Companies.List.Request.CreateQuery.self)
    }
}

extension IntercomContracts1.Companies.List {
    public enum Request {}
}

extension IntercomContracts1.Companies.List.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var order: IntercomContracts1.Companies.List.Request.CreateQuery.Order?

        public init(page: Int64? = nil, perPage: Int64? = nil, order: IntercomContracts1.Companies.List.Request.CreateQuery.Order? = nil) {
            self.page = page
            self.perPage = perPage
            self.order = order
        }
    }
}

extension IntercomContracts1.Companies.List.Request.CreateQuery.Order {
    public var description: String { rawValue }
}

extension IntercomContracts1.Companies.List.Request.CreateQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
