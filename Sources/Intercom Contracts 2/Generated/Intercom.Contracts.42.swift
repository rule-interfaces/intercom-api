public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
import JSON

extension IntercomContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Notes: Notes.Interface, Sendable {
        public protocol Interface {
            func get(noteId: String) async throws(Intercom.Failure) -> Intercom.Note
            func delete(noteId: String) async throws(Intercom.Failure) -> Intercom.DeletedNoteObject
        }
    }
}

extension IntercomContracts2.Notes: HTTP.Interface {}

extension IntercomContracts2.Notes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "notes"
        \.noteId
    }
}

extension IntercomContracts2.Notes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "notes"
        \.noteId
    }
}
