public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Interface
import JSON

extension IntercomContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Calls: Calls.Interface, Sendable {
        public protocol Interface {
            var recording: IntercomContracts2.Calls.Recording { get }
            var search: IntercomContracts2.Calls.Search { get }
            var transcript: IntercomContracts2.Calls.Transcript { get }
            func list(_ query: IntercomContracts2.Calls.Request.ListQuery) async throws(Intercom.Failure) -> Intercom.CallList
            func get(callId: String) async throws(Intercom.Failure) -> Intercom.Call
        }
    }
}

extension IntercomContracts2.Calls: HTTP.Interface {}

extension IntercomContracts2.Calls.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "calls"
        HTTP.Query.form(IntercomContracts2.Calls.Request.ListQuery.self)
    }
}

extension IntercomContracts2.Calls.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "calls"
        \.callId
    }
}

extension IntercomContracts2.Calls {
    public enum Request {}
}

extension IntercomContracts2.Calls.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}
