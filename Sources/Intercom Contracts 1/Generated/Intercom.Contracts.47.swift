public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
import JSON

extension IntercomContracts1.HelpCenter {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct HelpCenters: HelpCenters.Interface, Sendable {
        public protocol Interface {
            var redirects: IntercomContracts1.HelpCenter.HelpCenters.Redirects { get }
            func get(helpCenterId: String) async throws(Intercom.Failure) -> Intercom.HelpCenter
            func get() async throws(Intercom.Failure) -> Intercom.HelpCenterList
        }
    }
}

extension IntercomContracts1.HelpCenter.HelpCenters: HTTP.Interface {}

extension IntercomContracts1.HelpCenter.HelpCenters.GetHelpCenterId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "help_center/help_centers"
        \.helpCenterId
    }
}

extension IntercomContracts1.HelpCenter.HelpCenters.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "help_center/help_centers"
    }
}
