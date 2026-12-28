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

extension IntercomContracts2.Messages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func list(_ query: IntercomContracts2.Messages.Status.Request.ListQuery) async throws(Intercom.Failure) -> Intercom.WhatsappMessageStatusList
        }
    }
}

extension IntercomContracts2.Messages.Status: HTTP.Interface {}

extension IntercomContracts2.Messages.Status.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "messages/status"
        HTTP.Query.form(IntercomContracts2.Messages.Status.Request.ListQuery.self)
    }
}

extension IntercomContracts2.Messages.Status {
    public enum Request {}
}

extension IntercomContracts2.Messages.Status.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var rulesetId: String
        public var perPage: Int64?
        public var startingAfter: String?

        public init(rulesetId: String, perPage: Int64? = nil, startingAfter: String? = nil) {
            self.rulesetId = rulesetId
            self.perPage = perPage
            self.startingAfter = startingAfter
        }
    }
}
