public import Intercom_Contracts_1
public import Intercom_Types
public import JSON

extension Intercom.Path {
    public struct Contacts: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var contacts: Intercom.Path.Contacts { .init(contract: contract) }
}

extension Intercom.Path.Contacts {
    public func list(includeMergeHistory: Bool? = nil, escapeIdentity: Bool? = nil, perPage: Int64? = nil, startingAfter: String? = nil) async throws(Intercom.Failure) -> Intercom.ContactList {
        try await self.contract.contacts.list(
            IntercomContracts1.Contacts.Request.ListQuery(includeMergeHistory: includeMergeHistory, escapeIdentity: escapeIdentity, perPage: perPage, startingAfter: startingAfter)
        )
    }

    public func create(
        role: String? = nil,
        externalId: String? = nil,
        emailVerified: Bool? = nil,
        email: String? = nil,
        phone: String? = nil,
        name: String? = nil,
        avatar: String? = nil,
        signedUpAt: Int64? = nil,
        lastSeenAt: Int64? = nil,
        ownerId: String? = nil,
        unsubscribedFromEmails: Bool? = nil,
        smsConsent: Bool? = nil,
        unsubscribedFromSms: Bool? = nil,
        languageOverride: String? = nil,
        customAttributes: JSON? = nil
    ) async throws(Intercom.Failure) -> IntercomContracts1.Contacts.Reply.Create {
        try await self.contract.contacts.create(
            IntercomContracts1.Contacts.Request.Create(
                role: role,
                externalId: externalId,
                emailVerified: emailVerified,
                email: email,
                phone: phone,
                name: name,
                avatar: avatar,
                signedUpAt: signedUpAt,
                lastSeenAt: lastSeenAt,
                ownerId: ownerId,
                unsubscribedFromEmails: unsubscribedFromEmails,
                smsConsent: smsConsent,
                unsubscribedFromSms: unsubscribedFromSms,
                languageOverride: languageOverride,
                customAttributes: customAttributes
            )
        )
    }
}
