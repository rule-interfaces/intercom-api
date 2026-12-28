public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts1.Contacts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GrantedCompanies: GrantedCompanies.Interface, Sendable {
        public protocol Interface {
            func list(contactId: String, _ query: IntercomContracts1.Contacts.GrantedCompanies.Request.ListQuery) async throws(Intercom.Failure) -> Intercom.GrantedCompanyList
            func replace(contactId: String, _ request: IntercomContracts1.Contacts.GrantedCompanies.Request.Replace) async throws(Intercom.Failure) -> Intercom.GrantedCompanyList
            func delete(contactId: String, companyId: String) async throws(Intercom.Failure)
        }
    }
}

extension IntercomContracts1.Contacts.GrantedCompanies: HTTP.Interface {}

extension IntercomContracts1.Contacts.GrantedCompanies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("contacts/bulk/{}", "contacts/find_by_external_id/{}")
        "contacts"
        \.contactId
        "granted_companies"
        HTTP.Query.form(IntercomContracts1.Contacts.GrantedCompanies.Request.ListQuery.self)
    }
}

extension IntercomContracts1.Contacts.GrantedCompanies.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "contacts"
        \.contactId
        "granted_companies"
        HTTP.Body.json(IntercomContracts1.Contacts.GrantedCompanies.Request.Replace.self)
    }
}

extension IntercomContracts1.Contacts.GrantedCompanies.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "contacts"
        \.contactId
        "granted_companies"
        \.companyId
    }
}

extension IntercomContracts1.Contacts.GrantedCompanies {
    public enum Request {}
}

extension IntercomContracts1.Contacts.GrantedCompanies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var order: IntercomContracts1.Contacts.GrantedCompanies.Request.ListQuery.Order?

        public init(page: Int64? = nil, perPage: Int64? = nil, order: IntercomContracts1.Contacts.GrantedCompanies.Request.ListQuery.Order? = nil) {
            self.page = page
            self.perPage = perPage
            self.order = order
        }
    }
}

extension IntercomContracts1.Contacts.GrantedCompanies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var companyIds: [String]

        public init(companyIds: [String]) {
            self.companyIds = companyIds
        }
    }
}

extension IntercomContracts1.Contacts.GrantedCompanies.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension IntercomContracts1.Contacts.GrantedCompanies.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
