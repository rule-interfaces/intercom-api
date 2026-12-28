import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Export.Content {
    public struct Data: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Export.Content {
    public var data: Intercom.Path.Export.Content.Data { .init(contract: contract) }
}

extension Intercom.Path.Export.Content.Data {
    public func create(createdAtAfter: Int64, createdAtBefore: Int64) async throws(Intercom.Failure) -> Intercom.DataExport {
        try await self.contract.export.content.data.create(IntercomContracts1.Export.Content.Data.Request.Create(createdAtAfter: createdAtAfter, createdAtBefore: createdAtBefore))
    }
}
