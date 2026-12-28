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
    public struct Scroll: Scroll.Interface, Sendable {
        public protocol Interface {
            func list(_ query: IntercomContracts1.Companies.Scroll.Request.ListQuery) async throws(Intercom.Failure) -> Intercom.CompanyScroll?
        }
    }
}

extension IntercomContracts1.Companies.Scroll: HTTP.Interface {}

extension IntercomContracts1.Companies.Scroll.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "companies/scroll"
        HTTP.Query.form(IntercomContracts1.Companies.Scroll.Request.ListQuery.self)
    }
}

extension IntercomContracts1.Companies.Scroll {
    public enum Request {}
}

extension IntercomContracts1.Companies.Scroll.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var scrollParam: String?

        public init(scrollParam: String? = nil) {
            self.scrollParam = scrollParam
        }
    }
}
