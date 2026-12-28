public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Interface
import JSON

extension IntercomContracts1.Contacts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Segments: Segments.Interface, Sendable {
        public protocol Interface {
            func get(contactId: String) async throws(Intercom.Failure) -> Intercom.ContactSegments
        }
    }
}

extension IntercomContracts1.Contacts.Segments: HTTP.Interface {}

extension IntercomContracts1.Contacts.Segments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("contacts/bulk/{}", "contacts/find_by_external_id/{}")
        "contacts"
        \.contactId
        "segments"
    }
}
