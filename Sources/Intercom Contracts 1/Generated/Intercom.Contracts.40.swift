import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts1.Fin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Capabilities: Capabilities.Interface, Sendable {
        public protocol Interface {
            func create(_ request: IntercomContracts1.Fin.Capabilities.Request.Create) async throws(Intercom.Failure) -> IntercomContracts1.Fin.Capabilities.Reply.Create
        }
    }
}

extension IntercomContracts1.Fin.Capabilities: HTTP.Interface {}

extension IntercomContracts1.Fin.Capabilities.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "fin/capabilities"
        HTTP.Body.json(IntercomContracts1.Fin.Capabilities.Request.Create.self)
    }
}

extension IntercomContracts1.Fin.Capabilities {
    public enum Request {}
}

extension IntercomContracts1.Fin.Capabilities.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var user: Intercom.FinAgentUser

        public init(user: Intercom.FinAgentUser) {
            self.user = user
        }
    }
}

extension IntercomContracts1.Fin.Capabilities {
    public enum Reply {}
}

extension IntercomContracts1.Fin.Capabilities.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var version: String?
        public var capabilities: [IntercomContracts1.Fin.Capabilities.Reply.Create.Capabilities]?
        public var errors: Intercom.FinAgentAttributeErrors?

        public init(version: String? = nil, capabilities: [IntercomContracts1.Fin.Capabilities.Reply.Create.Capabilities]? = nil, errors: Intercom.FinAgentAttributeErrors? = nil) {
            self.version = version
            self.capabilities = capabilities
            self.errors = errors
        }
    }
}

extension IntercomContracts1.Fin.Capabilities.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capabilities: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        @Named("inputSchema")
        public var inputSchema: JSON?
        public var endpoint: String?
        public var method: String?

        public init(name: String? = nil, description: String? = nil, inputSchema: JSON? = nil, endpoint: String? = nil, method: String? = nil) {
            self.name = name
            self.description = description
            self.inputSchema = inputSchema
            self.endpoint = endpoint
            self.method = method
        }
    }
}
