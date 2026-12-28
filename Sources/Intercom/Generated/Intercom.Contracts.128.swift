import Intercom_Contracts_2
public import Intercom_Types

extension Intercom.Path {
    public struct Teams: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var teams: Intercom.Path.Teams { .init(contract: contract) }
}

extension Intercom.Path.Teams {
    public func get() async throws(Intercom.Failure) -> Intercom.TeamList { try await self.contract.teams.get() }
}
