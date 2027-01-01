public import Intercom_Contracts_1

extension Intercom.Path.Contacts {
    public struct Merge: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Contacts {
    public var merge: Intercom.Path.Contacts.Merge { .init(contract: contract) }
}

extension Intercom.Path.Contacts.Merge {
    public func create(
        from: String,
        into: String,
        includeMergeHistory: Bool? = nil,
        skipDuplicateValidation: Bool? = nil
    ) async throws(Intercom.Failure) -> IntercomContracts1.Contacts.Merge.Reply.Create {
        try await self.contract.contacts.merge.create(
            IntercomContracts1.Contacts.Merge.Request.CreateQuery(includeMergeHistory: includeMergeHistory),
            IntercomContracts1.Contacts.Merge.Request.Create(from: from, into: into, skipDuplicateValidation: skipDuplicateValidation)
        )
    }
}
