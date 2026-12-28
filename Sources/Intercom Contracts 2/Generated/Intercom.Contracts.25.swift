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
public import JSON
public import JSON_Macros

extension IntercomContracts2.DataConnectors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func get(dataConnectorId: String, _ query: IntercomContracts2.DataConnectors.Versions.Request.GetDataConnectorIdQuery) async throws(Intercom.Failure) -> Intercom.DataConnectorVersionList
            func get(dataConnectorId: String, versionId: Int64) async throws(Intercom.Failure) -> Intercom.DataConnectorVersion
            func update(dataConnectorId: String, versionId: Int64, _ request: IntercomContracts2.DataConnectors.Versions.Request.Update) async throws(Intercom.Failure) -> Intercom.DataConnectorVersion
        }
    }
}

extension IntercomContracts2.DataConnectors.Versions: HTTP.Interface {}

extension IntercomContracts2.DataConnectors.Versions.GetDataConnectorIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "data_connectors"
        \.dataConnectorId
        "versions"
        HTTP.Query.form(IntercomContracts2.DataConnectors.Versions.Request.GetDataConnectorIdQuery.self)
    }
}

extension IntercomContracts2.DataConnectors.Versions.GetDataConnectorIdVersionId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "data_connectors"
        \.dataConnectorId
        "versions"
        \.versionId
    }
}

extension IntercomContracts2.DataConnectors.Versions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "data_connectors"
        \.dataConnectorId
        "versions"
        \.versionId
        HTTP.Body.json(IntercomContracts2.DataConnectors.Versions.Request.Update.self)
    }
}

extension IntercomContracts2.DataConnectors.Versions {
    public enum Request {}
}

extension IntercomContracts2.DataConnectors.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetDataConnectorIdQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var startingAfter: String?

        public init(perPage: Int64? = nil, startingAfter: String? = nil) {
            self.perPage = perPage
            self.startingAfter = startingAfter
        }
    }
}

extension IntercomContracts2.DataConnectors.Versions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var note: String?

        public init(note: String? = nil) {
            self.note = note
        }
    }
}
