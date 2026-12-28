import Intercom_Contracts_2
public import Intercom_Types

extension Intercom.Path {
    public struct Emails: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var emails: Intercom.Path.Emails { .init(contract: contract) }
}

extension Intercom.Path.Emails {
    public func get() async throws(Intercom.Failure) -> Intercom.EmailList { try await self.contract.emails.get() }
}
