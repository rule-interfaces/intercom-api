import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.HelpCenter.HelpCenter {
    public struct Redirect: Sendable {
        package let contract: IntercomContracts.API
        package let helpCenterId: String
        package let id: String
    }
}

extension Intercom.Path.HelpCenter.HelpCenter {
    public func redirect(_ id: String) -> Intercom.Path.HelpCenter.HelpCenter.Redirect { .init(contract: contract, helpCenterId: helpCenterId, id: id) }
}

extension Intercom.Path.HelpCenter.HelpCenter.Redirect {
    public func get() async throws(Intercom.Failure) -> Intercom.HelpCenterRedirect { try await self.contract.helpCenter.helpCenters.redirects.get(helpCenterId: self.helpCenterId, id: self.id) }

    public func delete() async throws(Intercom.Failure) -> Intercom.DeletedHelpCenterRedirectObject {
        try await self.contract.helpCenter.helpCenters.redirects.delete(helpCenterId: self.helpCenterId, id: self.id)
    }
}
