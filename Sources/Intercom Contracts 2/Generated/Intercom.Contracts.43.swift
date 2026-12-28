public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
import JSON

extension IntercomContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Segments: Segments.Interface, Sendable {
        public protocol Interface {
            func get(_ query: IntercomContracts2.Segments.Request.GetQuery) async throws(Intercom.Failure) -> Intercom.SegmentList
            func get(segmentId: String, _ query: IntercomContracts2.Segments.Request.GetSegmentIdQuery) async throws(Intercom.Failure) -> Intercom.Segment
        }
    }
}

extension IntercomContracts2.Segments: HTTP.Interface {}

extension IntercomContracts2.Segments.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "segments"
        HTTP.Query.form(IntercomContracts2.Segments.Request.GetQuery.self)
    }
}

extension IntercomContracts2.Segments.GetSegmentId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "segments"
        \.segmentId
        HTTP.Query.form(IntercomContracts2.Segments.Request.GetSegmentIdQuery.self)
    }
}

extension IntercomContracts2.Segments {
    public enum Request {}
}

extension IntercomContracts2.Segments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeCount: Bool?
        public var type: String?

        public init(includeCount: Bool? = nil, type: String? = nil) {
            self.includeCount = includeCount
            self.type = type
        }
    }
}

extension IntercomContracts2.Segments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSegmentIdQuery: Hashable, Sendable, Form.Coded {
        public var includeCount: Bool?

        public init(includeCount: Bool? = nil) {
            self.includeCount = includeCount
        }
    }
}
