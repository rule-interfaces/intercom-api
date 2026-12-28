import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.TicketType {
    public struct Attribute: Sendable {
        package let contract: IntercomContracts.API
        package let ticketTypeId: String
        package let attributeId: String
    }
}

extension Intercom.Path.TicketType {
    public func attribute(_ attributeId: String) -> Intercom.Path.TicketType.Attribute { .init(contract: contract, ticketTypeId: ticketTypeId, attributeId: attributeId) }
}

extension Intercom.Path.TicketType.Attribute {
    public func update(
        name: String? = nil,
        description: String? = nil,
        requiredToCreate: Bool? = nil,
        requiredToCreateForContacts: Bool? = nil,
        visibleOnCreate: Bool? = nil,
        visibleToContacts: Bool? = nil,
        multiline: Bool? = nil,
        listItems: String? = nil,
        allowMultipleValues: Bool? = nil,
        archived: Bool? = nil
    ) async throws(Intercom.Failure) -> Intercom.TicketTypeAttribute? {
        try await self.contract.ticketTypes.attributes.update(
            ticketTypeId: self.ticketTypeId,
            attributeId: self.attributeId,
            IntercomContracts2.TicketTypes.Attributes.Request.Update(
                name: name,
                description: description,
                requiredToCreate: requiredToCreate,
                requiredToCreateForContacts: requiredToCreateForContacts,
                visibleOnCreate: visibleOnCreate,
                visibleToContacts: visibleToContacts,
                multiline: multiline,
                listItems: listItems,
                allowMultipleValues: allowMultipleValues,
                archived: archived
            )
        )
    }
}
