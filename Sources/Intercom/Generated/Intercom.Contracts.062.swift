public import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path {
    public struct Folders: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var folders: Intercom.Path.Folders { .init(contract: contract) }
}

extension Intercom.Path.Folders {
    public func list(page: Int64? = nil, perPage: Int64? = nil, parentFolderId: Int64? = nil) async throws(Intercom.Failure) -> IntercomContracts1.Folders.Reply.List {
        try await self.contract.folders.list(IntercomContracts1.Folders.Request.ListQuery(page: page, perPage: perPage, parentFolderId: parentFolderId))
    }

    public func create(folder: IntercomContracts1.Folders.Request.Create.Folder) async throws(Intercom.Failure) -> Intercom.Folder {
        try await self.contract.folders.create(IntercomContracts1.Folders.Request.Create(folder: folder))
    }
}
