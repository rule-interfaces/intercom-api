import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path {
    public struct Note: Sendable {
        package let contract: IntercomContracts.API
        package let noteId: String
    }
}

extension Intercom.Path {
    public func note(_ noteId: String) -> Intercom.Path.Note { .init(contract: contract, noteId: noteId) }
}

extension Intercom.Path.Note {
    public func get() async throws(Intercom.Failure) -> Intercom.Note { try await self.contract.notes.get(noteId: self.noteId) }

    public func delete() async throws(Intercom.Failure) -> Intercom.DeletedNoteObject { try await self.contract.notes.delete(noteId: self.noteId) }
}
