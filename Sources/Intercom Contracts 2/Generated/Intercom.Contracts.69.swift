public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
import JSON

extension IntercomContracts2.FinVoice {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PhoneNumber: PhoneNumber.Interface, Sendable {
        public protocol Interface {
            func get(phoneNumber: String) async throws(Intercom.Failure) -> Intercom.AiCallResponse
        }
    }
}

extension IntercomContracts2.FinVoice.PhoneNumber: HTTP.Interface {}

extension IntercomContracts2.FinVoice.PhoneNumber.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "fin_voice/phone_number"
        \.phoneNumber
    }
}
