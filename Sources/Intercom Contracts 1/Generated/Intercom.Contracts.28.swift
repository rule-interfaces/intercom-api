public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts1.Export.Content {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Data: Data.Interface, Sendable {
        public protocol Interface {
            func create(_ request: IntercomContracts1.Export.Content.Data.Request.Create) async throws(Intercom.Failure) -> Intercom.DataExport
            func get(jobIdentifier: String) async throws(Intercom.Failure) -> Intercom.DataExport
        }
    }
}

extension IntercomContracts1.Export.Content.Data: HTTP.Interface {}

extension IntercomContracts1.Export.Content.Data.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "export/content/data"
        HTTP.Body.json(IntercomContracts1.Export.Content.Data.Request.Create.self)
    }
}

extension IntercomContracts1.Export.Content.Data.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "export/content/data"
        \.jobIdentifier
    }
}

extension IntercomContracts1.Export.Content.Data {
    public enum Request {}
}

extension IntercomContracts1.Export.Content.Data.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var createdAtAfter: Int64
        public var createdAtBefore: Int64

        public init(createdAtAfter: Int64, createdAtBefore: Int64) {
            self.createdAtAfter = createdAtAfter
            self.createdAtBefore = createdAtBefore
        }
    }
}
