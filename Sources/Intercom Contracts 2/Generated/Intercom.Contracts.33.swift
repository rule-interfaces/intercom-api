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

extension IntercomContracts2.Messages.Whatsapp {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(_ query: IntercomContracts2.Messages.Whatsapp.Status.Request.GetQuery) async throws(Intercom.Failure) -> Intercom.WhatsappMessageStatus
        }
    }
}

extension IntercomContracts2.Messages.Whatsapp.Status: HTTP.Interface {}

extension IntercomContracts2.Messages.Whatsapp.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "messages/whatsapp/status"
        HTTP.Query.form(IntercomContracts2.Messages.Whatsapp.Status.Request.GetQuery.self)
    }
}

extension IntercomContracts2.Messages.Whatsapp.Status {
    public enum Request {}
}

extension IntercomContracts2.Messages.Whatsapp.Status.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var messageId: String

        public init(messageId: String) {
            self.messageId = messageId
        }
    }
}
