import Intercom_Contracts_2
public import Intercom_Types

extension Intercom.Path {
    public struct Team: Sendable {
        package let contract: IntercomContracts.API
        package let teamId: String
    }
}

extension Intercom.Path {
    public func team(_ teamId: String) -> Intercom.Path.Team { .init(contract: contract, teamId: teamId) }
}

extension Intercom.Path.Team {
    public func get() async throws(Intercom.Failure) -> Intercom.Team { try await self.contract.teams.get(teamId: self.teamId) }
}
