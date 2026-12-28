public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Intercom_Types
public import Interface

extension IntercomContracts1.Download {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ReportingData: ReportingData.Interface, Sendable {
        public protocol Interface {
            func get(jobIdentifier: String) async throws(Intercom.Failure) -> HTTP.Reply.Message<IntercomContracts1.Download.ReportingData.Reply.GetHeaders, [Byte]>
        }
    }
}

extension IntercomContracts1.Download.ReportingData: HTTP.Interface {}

extension IntercomContracts1.Download.ReportingData.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "download/reporting_data"
        \.jobIdentifier
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, IntercomContracts1.Download.ReportingData.Reply.GetHeaders>, HTTP.Reply.Octets>, Intercom.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(IntercomContracts1.Download.ReportingData.Reply.GetHeaders.self), HTTP.Reply.Octets()), or: Intercom.Failure.refusal)
    }
}

extension IntercomContracts1.Download.ReportingData {
    public enum Reply {}
}

extension IntercomContracts1.Download.ReportingData.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentEncoding: String?

        public init(contentEncoding: String? = nil) {
            self.contentEncoding = contentEncoding
        }
    }
}

extension IntercomContracts1.Download.ReportingData.Reply.GetHeaders {
    public static var names: [String] { ["Content-Encoding"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentEncoding: values.contentEncoding)
    }

    public var values: Values { .init(contentEncoding: contentEncoding) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension IntercomContracts1.Download.ReportingData.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-Encoding")
        public var contentEncoding: String?

        public init(contentEncoding: String? = nil) {
            self.contentEncoding = contentEncoding
        }
    }
}
