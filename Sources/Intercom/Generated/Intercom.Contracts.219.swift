public import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.TicketType {
    public struct Attributes: Sendable {
        package let contract: IntercomContracts.API
        package let ticketTypeId: String
    }
}

extension Intercom.Path.TicketType {
    public var attributes: Intercom.Path.TicketType.Attributes { .init(contract: contract, ticketTypeId: ticketTypeId) }
}

extension Intercom.Path.TicketType.Attributes {
    public func create(
        name: String,
        dataType: IntercomContracts2.TicketTypes.Attributes.Request.Create.DataType,
        description: String? = nil,
        requiredToCreate: Bool? = nil,
        requiredToCreateForContacts: Bool? = nil,
        visibleOnCreate: Bool? = nil,
        visibleToContacts: Bool? = nil,
        multiline: Bool? = nil,
        listItems: String? = nil,
        allowMultipleValues: Bool? = nil
    ) async throws(Intercom.Failure) -> Intercom.TicketTypeAttribute? {
        try await self.contract.ticketTypes.attributes.create(
            ticketTypeId: self.ticketTypeId,
            IntercomContracts2.TicketTypes.Attributes.Request.Create(
                name: name,
                dataType: dataType,
                description: description,
                requiredToCreate: requiredToCreate,
                requiredToCreateForContacts: requiredToCreateForContacts,
                visibleOnCreate: visibleOnCreate,
                visibleToContacts: visibleToContacts,
                multiline: multiline,
                listItems: listItems,
                allowMultipleValues: allowMultipleValues
            )
        )
    }
}
