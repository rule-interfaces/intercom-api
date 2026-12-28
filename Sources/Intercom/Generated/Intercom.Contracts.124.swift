public import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path {
    public struct PhoneCallRedirects: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var phoneCallRedirects: Intercom.Path.PhoneCallRedirects { .init(contract: contract) }
}

extension Intercom.Path.PhoneCallRedirects {
    public func create(
        phone: String,
        customAttributes: [String: IntercomContracts2.PhoneCallRedirects.Request.Create.CustomAttributes]? = nil,
        body: String? = nil,
        sendNotification: Bool? = nil,
        userInputPhone: String? = nil,
        country: String? = nil
    ) async throws(Intercom.Failure) -> Intercom.PhoneSwitch? {
        try await self.contract.phoneCallRedirects.create(
            IntercomContracts2.PhoneCallRedirects.Request.Create(
                phone: phone,
                customAttributes: customAttributes,
                body: body,
                sendNotification: sendNotification,
                userInputPhone: userInputPhone,
                country: country
            )
        )
    }
}
