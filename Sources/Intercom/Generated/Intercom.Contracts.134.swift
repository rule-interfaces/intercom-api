public import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1
public import JSON

extension Intercom.Path {
    public struct Visitors: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var visitors: Intercom.Path.Visitors { .init(contract: contract) }
}

extension Intercom.Path.Visitors {
    public func get(userId: String) async throws(Intercom.Failure) -> Intercom.Visitor? { try await self.contract.visitors.get(IntercomContracts2.Visitors.Request.GetQuery(userId: userId)) }

    public func update(
        id: String? = nil,
        userId: String? = nil,
        name: String? = nil,
        email: String? = nil,
        phone: String? = nil,
        ownerId: Int64? = nil,
        lastRequestAt: Int64? = nil,
        lastSeenIp: String? = nil,
        lastSeenUserAgent: String? = nil,
        unsubscribedFromEmails: Bool? = nil,
        languageOverride: String? = nil,
        avatar: String? = nil,
        companies: [JSON]? = nil,
        utmCampaign: String? = nil,
        utmContent: String? = nil,
        utmMedium: String? = nil,
        utmSource: String? = nil,
        utmTerm: String? = nil,
        customAttributes: [String: IntercomContracts2.Visitors.Request.Update.CustomAttributes]? = nil
    ) async throws(Intercom.Failure) -> Intercom.Visitor? {
        try await self.contract.visitors.update(
            IntercomContracts2.Visitors.Request.Update(
                id: id,
                userId: userId,
                name: name,
                email: email,
                phone: phone,
                ownerId: ownerId,
                lastRequestAt: lastRequestAt,
                lastSeenIp: lastSeenIp,
                lastSeenUserAgent: lastSeenUserAgent,
                unsubscribedFromEmails: unsubscribedFromEmails,
                languageOverride: languageOverride,
                avatar: avatar,
                companies: companies,
                utmCampaign: utmCampaign,
                utmContent: utmContent,
                utmMedium: utmMedium,
                utmSource: utmSource,
                utmTerm: utmTerm,
                customAttributes: customAttributes
            )
        )
    }
}
