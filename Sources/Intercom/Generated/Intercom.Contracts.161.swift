import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path {
    public struct Audience: Sendable {
        package let contract: IntercomContracts.API
        package let id: String
    }
}

extension Intercom.Path {
    public func audience(_ id: String) -> Intercom.Path.Audience { .init(contract: contract, id: id) }
}

extension Intercom.Path.Audience {
    public func get() async throws(Intercom.Failure) -> Intercom.Audience { try await self.contract.audiences.get(id: self.id) }

    public func update(name: String? = nil, predicates: [Intercom.Predicate]? = nil, rolePredicates: [Intercom.Predicate]? = nil) async throws(Intercom.Failure) -> Intercom.Audience {
        try await self.contract.audiences.update(id: self.id, IntercomContracts1.Audiences.Request.Update(name: name, predicates: predicates, rolePredicates: rolePredicates))
    }

    public func delete() async throws(Intercom.Failure) { try await self.contract.audiences.delete(id: self.id) }
}
