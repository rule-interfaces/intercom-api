public import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path {
    public struct Folder: Sendable {
        package let contract: IntercomContracts.API
        package let id: Int64
    }
}

extension Intercom.Path {
    public func folder(_ id: Int64) -> Intercom.Path.Folder { .init(contract: contract, id: id) }
}

extension Intercom.Path.Folder {
    public func get() async throws(Intercom.Failure) -> Intercom.Folder { try await self.contract.folders.get(id: self.id) }

    public func update(folder: IntercomContracts1.Folders.Request.Update.Folder) async throws(Intercom.Failure) -> Intercom.Folder {
        try await self.contract.folders.update(id: self.id, IntercomContracts1.Folders.Request.Update(folder: folder))
    }

    public func delete() async throws(Intercom.Failure) -> Intercom.DeletedFolderObject { try await self.contract.folders.delete(id: self.id) }
}
