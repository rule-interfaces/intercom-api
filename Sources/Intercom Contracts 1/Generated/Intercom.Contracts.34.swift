public import Byte
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Intercom_Types
public import Interface

extension IntercomContracts1.Download.Content {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Data: Data.Interface, Sendable {
        public protocol Interface {
            func get(jobIdentifier: String) async throws(Intercom.Failure) -> [Byte]
        }
    }
}

extension IntercomContracts1.Download.Content.Data: HTTP.Interface {}

extension IntercomContracts1.Download.Content.Data.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "download/content/data"
        \.jobIdentifier
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Intercom.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Intercom.Failure.refusal)
    }
}
