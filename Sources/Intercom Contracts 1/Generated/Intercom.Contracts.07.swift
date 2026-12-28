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

extension IntercomContracts1.Admins {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FindByEmail: FindByEmail.Interface, Sendable {
        public protocol Interface {
            func get(_ query: IntercomContracts1.Admins.FindByEmail.Request.GetQuery) async throws(Intercom.Failure) -> Intercom.Admin?
        }
    }
}

extension IntercomContracts1.Admins.FindByEmail: HTTP.Interface {}

extension IntercomContracts1.Admins.FindByEmail.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admins/find_by_email"
        HTTP.Query.form(IntercomContracts1.Admins.FindByEmail.Request.GetQuery.self)
    }
}

extension IntercomContracts1.Admins.FindByEmail {
    public enum Request {}
}

extension IntercomContracts1.Admins.FindByEmail.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var email: String

        public init(email: String) {
            self.email = email
        }
    }
}
