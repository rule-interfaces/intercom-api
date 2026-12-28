public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension IntercomContracts2.Calls {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func create(_ request: IntercomContracts2.Calls.Search.Request.Create) async throws(Intercom.Failure) -> IntercomContracts2.Calls.Search.Reply.Create
        }
    }
}

extension IntercomContracts2.Calls.Search: HTTP.Interface {}

extension IntercomContracts2.Calls.Search.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "calls/search"
        HTTP.Body.json(IntercomContracts2.Calls.Search.Request.Create.self)
    }
}

extension IntercomContracts2.Calls.Search {
    public enum Request {}
}

extension IntercomContracts2.Calls.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var conversationIds: [String]

        public init(conversationIds: [String]) {
            self.conversationIds = conversationIds
        }
    }
}

extension IntercomContracts2.Calls.Search {
    public enum Reply {}
}

extension IntercomContracts2.Calls.Search.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var data: [IntercomContracts2.Calls.Search.Reply.Create.Data]?

        public init(type: String? = nil, data: [IntercomContracts2.Calls.Search.Reply.Create.Data]? = nil) {
            self.type = type
            self.data = data
        }
    }
}

extension IntercomContracts2.Calls.Search.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var conversationId: String?
        public var adminId: String?
        public var contactId: String?
        public var state: String?
        public var initiatedAt: Intercom.Datetime?
        public var answeredAt: Intercom.Datetime?
        public var endedAt: Intercom.Datetime?
        public var createdAt: Intercom.Datetime?
        public var updatedAt: Intercom.Datetime?
        public var recordingUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var transcriptionUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var callType: String?
        public var direction: String?
        public var endedReason: String?
        public var phone: String?
        public var finRecordingUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var finTranscriptionUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var duration: Int64?
        public var talkTime: Int64?
        public var queueTime: Int64?
        public var holdTime: Int64?
        public var transcript: [Intercom.CallTranscriptTurn]?
        public var transcriptStatus: String?

        public init(
            type: String? = nil,
            id: String? = nil,
            conversationId: String? = nil,
            adminId: String? = nil,
            contactId: String? = nil,
            state: String? = nil,
            initiatedAt: Intercom.Datetime? = nil,
            answeredAt: Intercom.Datetime? = nil,
            endedAt: Intercom.Datetime? = nil,
            createdAt: Intercom.Datetime? = nil,
            updatedAt: Intercom.Datetime? = nil,
            recordingUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            transcriptionUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            callType: String? = nil,
            direction: String? = nil,
            endedReason: String? = nil,
            phone: String? = nil,
            finRecordingUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            finTranscriptionUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            duration: Int64? = nil,
            talkTime: Int64? = nil,
            queueTime: Int64? = nil,
            holdTime: Int64? = nil,
            transcript: [Intercom.CallTranscriptTurn]? = nil,
            transcriptStatus: String? = nil
        ) {
            self.type = type
            self.id = id
            self.conversationId = conversationId
            self.adminId = adminId
            self.contactId = contactId
            self.state = state
            self.initiatedAt = initiatedAt
            self.answeredAt = answeredAt
            self.endedAt = endedAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.recordingUrl = recordingUrl
            self.transcriptionUrl = transcriptionUrl
            self.callType = callType
            self.direction = direction
            self.endedReason = endedReason
            self.phone = phone
            self.finRecordingUrl = finRecordingUrl
            self.finTranscriptionUrl = finTranscriptionUrl
            self.duration = duration
            self.talkTime = talkTime
            self.queueTime = queueTime
            self.holdTime = holdTime
            self.transcript = transcript
            self.transcriptStatus = transcriptStatus
        }
    }
}
