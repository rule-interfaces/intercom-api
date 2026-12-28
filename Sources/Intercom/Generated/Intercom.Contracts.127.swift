public import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path {
    public struct Tags: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var tags: Intercom.Path.Tags { .init(contract: contract) }
}

extension Intercom.Path.Tags {
    public func get(
        id: String? = nil,
        taggableType: IntercomContracts2.Tags.Request.GetQuery.TaggableType? = nil,
        taggableId: String? = nil,
        userId: String? = nil,
        email: String? = nil,
        companyId: String? = nil,
        name: String? = nil
    ) async throws(Intercom.Failure) -> IntercomContracts2.Tags.Reply.GetQuery {
        try await self.contract.tags.get(
            IntercomContracts2.Tags.Request.GetQuery(id: id, taggableType: taggableType, taggableId: taggableId, userId: userId, email: email, companyId: companyId, name: name)
        )
    }

    public func create(_ request: IntercomContracts2.Tags.Request.CreateBody) async throws(Intercom.Failure) -> Intercom.TagCreateResponse { try await self.contract.tags.create(request) }
}
