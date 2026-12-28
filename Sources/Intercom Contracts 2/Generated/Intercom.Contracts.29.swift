public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts2.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summaries: Summaries.Interface, Sendable {
        public protocol Interface {
            func create(_ request: IntercomContracts2.Events.Summaries.Request.Create) async throws(Intercom.Failure)
        }
    }
}

extension IntercomContracts2.Events.Summaries: HTTP.Interface {}

extension IntercomContracts2.Events.Summaries.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "events/summaries"
        HTTP.Body.json(IntercomContracts2.Events.Summaries.Request.Create.self)
    }
}

extension IntercomContracts2.Events.Summaries {
    public enum Request {}
}

extension IntercomContracts2.Events.Summaries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var eventSummaries: [IntercomContracts2.Events.Summaries.Request.Create.EventSummaries]
        public var userId: String?
        public var id: String?
        public var email: String?

        public init(eventSummaries: [IntercomContracts2.Events.Summaries.Request.Create.EventSummaries], userId: String? = nil, id: String? = nil, email: String? = nil) {
            self.eventSummaries = eventSummaries
            self.userId = userId
            self.id = id
            self.email = email
        }
    }
}

extension IntercomContracts2.Events.Summaries.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventSummaries: Hashable, Sendable, JSON.Coded {
        public var eventName: String
        public var count: Int64
        public var first: Int64
        public var last: Int64

        public init(eventName: String, count: Int64, first: Int64, last: Int64) {
            self.eventName = eventName
            self.count = count
            self.first = first
            self.last = last
        }
    }
}
