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

extension IntercomContracts1.Contacts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Activities: Activities.Interface, Sendable {
        public protocol Interface {
            func get(_ query: IntercomContracts1.Contacts.Activities.Request.GetQuery) async throws(Intercom.Failure) -> Intercom.ContactActivityList
        }
    }
}

extension IntercomContracts1.Contacts.Activities: HTTP.Interface {}

extension IntercomContracts1.Contacts.Activities.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "contacts/activities"
        HTTP.Query.form(IntercomContracts1.Contacts.Activities.Request.GetQuery.self)
    }
}

extension IntercomContracts1.Contacts.Activities {
    public enum Request {}
}

extension IntercomContracts1.Contacts.Activities.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var startingAfter: String?

        public init(perPage: Int64? = nil, startingAfter: String? = nil) {
            self.perPage = perPage
            self.startingAfter = startingAfter
        }
    }
}
