import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path {
    public struct Email: Sendable {
        package let contract: IntercomContracts.API
        package let id: String
    }
}

extension Intercom.Path {
    public func email(_ id: String) -> Intercom.Path.Email { .init(contract: contract, id: id) }
}

extension Intercom.Path.Email {
    public func get() async throws(Intercom.Failure) -> Intercom.EmailSetting { try await self.contract.emails.get(id: self.id) }
}
