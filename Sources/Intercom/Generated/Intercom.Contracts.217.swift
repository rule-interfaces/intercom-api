import Intercom_Contracts_2
public import Intercom_Types

extension Intercom.Path.Team {
    public struct Metrics: Sendable {
        package let contract: IntercomContracts.API
        package let teamId: String
    }
}

extension Intercom.Path.Team {
    public var metrics: Intercom.Path.Team.Metrics { .init(contract: contract, teamId: teamId) }
}

extension Intercom.Path.Team.Metrics {
    public func get(idleThreshold: Int64? = nil) async throws(Intercom.Failure) -> Intercom.TeamMetricList {
        try await self.contract.teams.metrics.get(teamId: self.teamId, IntercomContracts2.Teams.Metrics.Request.GetQuery(idleThreshold: idleThreshold))
    }
}
