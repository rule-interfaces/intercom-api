public import Coder
public import IETF_RFC_3986
public import Intercom_Types_1
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Call: Hashable, Sendable, JSON.Coded {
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
            holdTime: Int64? = nil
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
        }
    }
}
