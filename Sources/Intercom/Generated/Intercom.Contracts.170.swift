public import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.Company {
    public struct Notes: Sendable {
        package let contract: IntercomContracts.API
        package let companyId: String
    }
}

extension Intercom.Path.Company {
    public var notes: Intercom.Path.Company.Notes { .init(contract: contract, companyId: companyId) }
}

extension Intercom.Path.Company.Notes {
    public func list(page: Int64? = nil, perPage: Int64? = nil, order: IntercomContracts1.Companies.Notes.Request.ListQuery.Order? = nil) async throws(Intercom.Failure) -> Intercom.NoteList {
        try await self.contract.companies.notes.list(companyId: self.companyId, IntercomContracts1.Companies.Notes.Request.ListQuery(page: page, perPage: perPage, order: order))
    }

    public func create(body: String, adminId: String? = nil) async throws(Intercom.Failure) -> Intercom.Note {
        try await self.contract.companies.notes.create(companyId: self.companyId, IntercomContracts1.Companies.Notes.Request.Create(body: body, adminId: adminId))
    }
}
