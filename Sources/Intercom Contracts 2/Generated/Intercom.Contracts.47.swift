public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
import JSON
import JSON_IETF_RFC_3986

extension IntercomContracts2.Calls {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Recording: Recording.Interface, Sendable {
        public protocol Interface {
            func get(callId: String) async throws(Intercom.Failure) -> HTTP.Reply.Message<IntercomContracts2.Calls.Recording.Reply.GetHeaders, HTTP.Reply.Nothing>
            func delete(callId: String, _ query: IntercomContracts2.Calls.Recording.Request.DeleteQuery) async throws(Intercom.Failure) -> Intercom.DeletedCallRecordingObject
        }
    }
}

extension IntercomContracts2.Calls.Recording: HTTP.Interface {}

extension IntercomContracts2.Calls.Recording.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "calls"
        \.callId
        "recording"
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, IntercomContracts2.Calls.Recording.Reply.GetHeaders>, HTTP.Reply.Nothing>, Intercom.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(IntercomContracts2.Calls.Recording.Reply.GetHeaders.self), HTTP.Reply.Nothing(), redirects: true), or: Intercom.Failure.refusal)
    }
}

extension IntercomContracts2.Calls.Recording.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "calls"
        \.callId
        "recording"
        HTTP.Query.form(IntercomContracts2.Calls.Recording.Request.DeleteQuery.self)
    }
}

extension IntercomContracts2.Calls.Recording {
    public enum Request {}
}

extension IntercomContracts2.Calls.Recording.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var includeTranscripts: Bool?

        public init(includeTranscripts: Bool? = nil) {
            self.includeTranscripts = includeTranscripts
        }
    }
}

extension IntercomContracts2.Calls.Recording {
    public enum Reply {}
}

extension IntercomContracts2.Calls.Recording.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.location = location
        }
    }
}

extension IntercomContracts2.Calls.Recording.Reply.GetHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension IntercomContracts2.Calls.Recording.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.location = location
        }
    }
}
