public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Interface
import JSON

extension IntercomContracts1.Companies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Segments: Segments.Interface, Sendable {
        public protocol Interface {
            func get(companyId: String) async throws(Intercom.Failure) -> Intercom.CompanyAttachedSegments
        }
    }
}

extension IntercomContracts1.Companies.Segments: HTTP.Interface {}

extension IntercomContracts1.Companies.Segments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("companies/bulk/{}")
        "companies"
        \.companyId
        "segments"
    }
}
