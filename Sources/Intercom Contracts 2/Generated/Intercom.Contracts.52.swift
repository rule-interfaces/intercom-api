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

extension IntercomContracts2.Teams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metrics: Metrics.Interface, Sendable {
        public protocol Interface {
            func get(teamId: String, _ query: IntercomContracts2.Teams.Metrics.Request.GetQuery) async throws(Intercom.Failure) -> Intercom.TeamMetricList
        }
    }
}

extension IntercomContracts2.Teams.Metrics: HTTP.Interface {}

extension IntercomContracts2.Teams.Metrics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "teams"
        \.teamId
        "metrics"
        HTTP.Query.form(IntercomContracts2.Teams.Metrics.Request.GetQuery.self)
    }
}

extension IntercomContracts2.Teams.Metrics {
    public enum Request {}
}

extension IntercomContracts2.Teams.Metrics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var idleThreshold: Int64?

        public init(idleThreshold: Int64? = nil) {
            self.idleThreshold = idleThreshold
        }
    }
}
