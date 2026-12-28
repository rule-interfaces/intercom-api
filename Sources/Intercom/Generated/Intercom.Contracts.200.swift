public import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path {
    public struct DataAttribute: Sendable {
        package let contract: IntercomContracts.API
        package let dataAttributeId: Int64
    }
}

extension Intercom.Path {
    public func dataAttribute(_ dataAttributeId: Int64) -> Intercom.Path.DataAttribute { .init(contract: contract, dataAttributeId: dataAttributeId) }
}

extension Intercom.Path.DataAttribute {
    public func update(
        options: [IntercomContracts2.DataAttributes.Request.Update.Options],
        archived: Bool? = nil,
        description: String? = nil,
        messengerWritable: Bool? = nil
    ) async throws(Intercom.Failure) -> Intercom.DataAttribute {
        try await self.contract.dataAttributes.update(
            dataAttributeId: self.dataAttributeId,
            IntercomContracts2.DataAttributes.Request.Update(options: options, archived: archived, description: description, messengerWritable: messengerWritable)
        )
    }
}
