public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
import JSON

extension IntercomContracts1.Contacts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Banners: Banners.Interface, Sendable {
        public protocol Interface {
            func get(contactId: String) async throws(Intercom.Failure) -> Intercom.BannerList
            func dismiss(contactId: String, viewId: String) async throws(Intercom.Failure) -> Intercom.BannerDismiss
        }
    }
}

extension IntercomContracts1.Contacts.Banners: HTTP.Interface {}

extension IntercomContracts1.Contacts.Banners.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("contacts/bulk/{}", "contacts/find_by_external_id/{}")
        "contacts"
        \.contactId
        "banners"
    }
}

extension IntercomContracts1.Contacts.Banners.Dismiss: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "contacts"
        \.contactId
        "banners"
        \.viewId
        "dismiss"
    }
}
