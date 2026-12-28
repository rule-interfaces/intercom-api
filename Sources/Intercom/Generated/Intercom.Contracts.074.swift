import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.Contacts.Merge {
    public struct Preview: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Contacts.Merge {
    public var preview: Intercom.Path.Contacts.Merge.Preview { .init(contract: contract) }
}

extension Intercom.Path.Contacts.Merge.Preview {
    public func create(from: String, into: String, skipDuplicateValidation: Bool? = nil, customAttributeNames: [String]? = nil) async throws(Intercom.Failure) -> Intercom.MergePreviewResponse {
        try await self.contract.contacts.merge.preview.create(
            IntercomContracts1.Contacts.Merge.Preview.Request.Create(from: from, into: into, skipDuplicateValidation: skipDuplicateValidation, customAttributeNames: customAttributeNames)
        )
    }
}
