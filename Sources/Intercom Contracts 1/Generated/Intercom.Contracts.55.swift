public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Interface
import JSON

extension IntercomContracts1.Companies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Contacts: Contacts.Interface, Sendable {
        public protocol Interface {
            func list(companyId: String, _ query: IntercomContracts1.Companies.Contacts.Request.ListQuery) async throws(Intercom.Failure) -> Intercom.CompanyAttachedContacts
        }
    }
}

extension IntercomContracts1.Companies.Contacts: HTTP.Interface {}

extension IntercomContracts1.Companies.Contacts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("companies/bulk/{}")
        "companies"
        \.companyId
        "contacts"
        HTTP.Query.form(IntercomContracts1.Companies.Contacts.Request.ListQuery.self)
    }
}

extension IntercomContracts1.Companies.Contacts {
    public enum Request {}
}

extension IntercomContracts1.Companies.Contacts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var startingAfter: String?
        public var includeMergeHistory: String?

        public init(perPage: Int64? = nil, startingAfter: String? = nil, includeMergeHistory: String? = nil) {
            self.perPage = perPage
            self.startingAfter = startingAfter
            self.includeMergeHistory = includeMergeHistory
        }
    }
}
