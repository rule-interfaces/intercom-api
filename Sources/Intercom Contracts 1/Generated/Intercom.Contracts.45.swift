public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Procedures: Procedures.Interface, Sendable {
        public protocol Interface {
            func proactiveTrigger(procedureId: String, _ request: IntercomContracts1.Procedures.Request.ProactiveTrigger) async throws(Intercom.Failure) -> Intercom.TriggerProcedureResponse
        }
    }
}

extension IntercomContracts1.Procedures: HTTP.Interface {}

extension IntercomContracts1.Procedures.ProactiveTrigger: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "procedures"
        \.procedureId
        "proactive_trigger"
        HTTP.Body.json(IntercomContracts1.Procedures.Request.ProactiveTrigger.self)
    }
}

extension IntercomContracts1.Procedures {
    public enum Request {}
}

extension IntercomContracts1.Procedures.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProactiveTrigger: Hashable, Sendable, JSON.Coded {
        public var user: IntercomContracts1.Procedures.Request.ProactiveTrigger.User
        public var locale: String?
        public var context: JSON?

        public init(user: IntercomContracts1.Procedures.Request.ProactiveTrigger.User, locale: String? = nil, context: JSON? = nil) {
            self.user = user
            self.locale = locale
            self.context = context
        }
    }
}

extension IntercomContracts1.Procedures.Request.ProactiveTrigger {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
