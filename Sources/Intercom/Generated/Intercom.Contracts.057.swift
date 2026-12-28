public import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.HelpCenter.HelpCenter {
    public struct Redirects: Sendable {
        package let contract: IntercomContracts.API
        package let helpCenterId: String
    }
}

extension Intercom.Path.HelpCenter.HelpCenter {
    public var redirects: Intercom.Path.HelpCenter.HelpCenter.Redirects { .init(contract: contract, helpCenterId: helpCenterId) }
}

extension Intercom.Path.HelpCenter.HelpCenter.Redirects {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Intercom.Failure) -> Intercom.HelpCenterRedirectList {
        try await self.contract.helpCenter.helpCenters.redirects.list(
            helpCenterId: self.helpCenterId,
            IntercomContracts1.HelpCenter.HelpCenters.Redirects.Request.ListQuery(page: page, perPage: perPage)
        )
    }

    public func create(
        fromUrl: String,
        locale: String,
        targetType: IntercomContracts1.HelpCenter.HelpCenters.Redirects.Request.Create.TargetType,
        targetId: String? = nil
    ) async throws(Intercom.Failure) -> Intercom.HelpCenterRedirect {
        try await self.contract.helpCenter.helpCenters.redirects.create(
            helpCenterId: self.helpCenterId,
            IntercomContracts1.HelpCenter.HelpCenters.Redirects.Request.Create(fromUrl: fromUrl, locale: locale, targetType: targetType, targetId: targetId)
        )
    }
}
