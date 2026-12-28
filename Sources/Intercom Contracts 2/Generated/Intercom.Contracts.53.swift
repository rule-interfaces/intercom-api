public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Interface
import JSON

extension IntercomContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Teams: Teams.Interface, Sendable {
        public protocol Interface {
            var metrics: IntercomContracts2.Teams.Metrics { get }
            func get() async throws(Intercom.Failure) -> Intercom.TeamList
            func get(teamId: String) async throws(Intercom.Failure) -> Intercom.Team
        }
    }
}

extension IntercomContracts2.Teams: HTTP.Interface {}

extension IntercomContracts2.Teams.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "teams"
    }
}

extension IntercomContracts2.Teams.GetTeamId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "teams"
        \.teamId
    }
}
