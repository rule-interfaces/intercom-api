import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path {
    public struct Audiences: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var audiences: Intercom.Path.Audiences { .init(contract: contract) }
}

extension Intercom.Path.Audiences {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Intercom.Failure) -> Intercom.AudienceList {
        try await self.contract.audiences.list(IntercomContracts1.Audiences.Request.ListQuery(page: page, perPage: perPage))
    }

    public func create(name: String, predicates: [Intercom.Predicate]? = nil, rolePredicates: [Intercom.Predicate]? = nil) async throws(Intercom.Failure) -> Intercom.Audience {
        try await self.contract.audiences.create(IntercomContracts1.Audiences.Request.Create(name: name, predicates: predicates, rolePredicates: rolePredicates))
    }
}
