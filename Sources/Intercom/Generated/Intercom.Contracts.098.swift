public import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path {
    public struct DataAttributes: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var dataAttributes: Intercom.Path.DataAttributes { .init(contract: contract) }
}

extension Intercom.Path.DataAttributes {
    public func get(model: IntercomContracts2.DataAttributes.Request.GetQuery.Model? = nil, includeArchived: Bool? = nil) async throws(Intercom.Failure) -> Intercom.DataAttributeList {
        try await self.contract.dataAttributes.get(IntercomContracts2.DataAttributes.Request.GetQuery(model: model, includeArchived: includeArchived))
    }

    public func create(
        name: String,
        model: IntercomContracts2.DataAttributes.Request.Create.Model,
        dataType: IntercomContracts2.DataAttributes.Request.Create.DataType,
        description: String? = nil,
        messengerWritable: Bool? = nil,
        options: [IntercomContracts2.DataAttributes.Request.Create.Options]? = nil
    ) async throws(Intercom.Failure) -> Intercom.DataAttribute {
        try await self.contract.dataAttributes.create(
            IntercomContracts2.DataAttributes.Request.Create(name: name, model: model, dataType: dataType, description: description, messengerWritable: messengerWritable, options: options)
        )
    }
}
