import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path {
    public struct Tag: Sendable {
        package let contract: IntercomContracts.API
        package let tagId: String
    }
}

extension Intercom.Path {
    public func tag(_ tagId: String) -> Intercom.Path.Tag { .init(contract: contract, tagId: tagId) }
}

extension Intercom.Path.Tag {
    public func get() async throws(Intercom.Failure) -> Intercom.Tag { try await self.contract.tags.get(tagId: self.tagId) }

    public func update(archived: Bool) async throws(Intercom.Failure) -> Intercom.Tag {
        try await self.contract.tags.update(tagId: self.tagId, IntercomContracts2.Tags.Request.Update(archived: archived))
    }

    public func delete() async throws(Intercom.Failure) { try await self.contract.tags.delete(tagId: self.tagId) }
}
