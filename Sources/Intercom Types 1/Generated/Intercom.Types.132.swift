public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HitlEvent: Hashable, Sendable, JSON.Coded {
        public var hitlCycleId: String?
        public var eventType: Intercom.HitlEvent.EventType?
        public var conversationPartId: String?
        public var ruleId: String?
        public var ruleName: String?
        public var createdAt: Int64?
        public var data: Intercom.HitlEvent.Data?

        public init(
            hitlCycleId: String? = nil,
            eventType: Intercom.HitlEvent.EventType? = nil,
            conversationPartId: String? = nil,
            ruleId: String? = nil,
            ruleName: String? = nil,
            createdAt: Int64? = nil,
            data: Intercom.HitlEvent.Data? = nil
        ) {
            self.hitlCycleId = hitlCycleId
            self.eventType = eventType
            self.conversationPartId = conversationPartId
            self.ruleId = ruleId
            self.ruleName = ruleName
            self.createdAt = createdAt
            self.data = data
        }
    }
}

extension Intercom.HitlEvent.EventType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fin_consultation_started": .finConsultationStarted
            case "fin_draft_proposed": .finDraftProposed
            case "fin_teammate_input_received": .finTeammateInputReceived
            case "fin_draft_revised": .finDraftRevised
            case "fin_consultation_finished": .finConsultationFinished
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .finConsultationStarted: "fin_consultation_started"
        case .finDraftProposed: "fin_draft_proposed"
        case .finTeammateInputReceived: "fin_teammate_input_received"
        case .finDraftRevised: "fin_draft_revised"
        case .finConsultationFinished: "fin_consultation_finished"
        case .other(let value): value
        }
    }
}

extension Intercom.HitlEvent.Data.Channel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "email": .email
            case "chat": .chat
            case "voice": .voice
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "email"
        case .chat: "chat"
        case .voice: "voice"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Intercom.HitlEvent.Data.Outcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "taken_over": .takenOver
            case "timed_out_sent": .timedOutSent
            case "timed_out_escalated": .timedOutEscalated
            case "superseded": .superseded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "approved"
        case .takenOver: "taken_over"
        case .timedOutSent: "timed_out_sent"
        case .timedOutEscalated: "timed_out_escalated"
        case .superseded: "superseded"
        case .other(let value): value
        }
    }
}

extension Intercom.HitlEvent.Data.ApprovedDraftType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "original": .original
            case "revised": .revised
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .original: "original"
        case .revised: "revised"
        case .other(let value): value
        }
    }
}

extension Intercom.HitlEvent.Data {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case chat
        case voice
        case unknown
        case other(String)
    }
}

extension Intercom.HitlEvent.Data {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case takenOver
        case timedOutSent
        case timedOutEscalated
        case superseded
        case other(String)
    }
}

extension Intercom.HitlEvent.Data {
    public enum ApprovedDraftType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case original
        case revised
        case other(String)
    }
}

extension Intercom.HitlEvent {
    public enum EventType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case finConsultationStarted
        case finDraftProposed
        case finTeammateInputReceived
        case finDraftRevised
        case finConsultationFinished
        case other(String)
    }
}

extension Intercom.HitlEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var channel: Intercom.HitlEvent.Data.Channel?
        public var ruleThresholdPercent: Int64?
        public var confidencePercent: Int64?
        public var sharpAsk: String?
        public var askRationale: String?
        public var issueSummary: String?
        public var customerQuestion: String?
        public var draft: String?
        public var roundIndex: Int64?
        public var teammateInput: String?
        public var reviewerAdminId: String?
        public var regenerationOutcome: String?
        public var revisedDraft: String?
        public var outcome: Intercom.HitlEvent.Data.Outcome?
        public var approvedDraftType: Intercom.HitlEvent.Data.ApprovedDraftType?
        public var finalDraft: String?
        public var sentText: String?
        public var durationSeconds: Int64?
        public var roundsCount: Int64?
        public var payloadTruncated: Bool?

        public init(
            channel: Intercom.HitlEvent.Data.Channel? = nil,
            ruleThresholdPercent: Int64? = nil,
            confidencePercent: Int64? = nil,
            sharpAsk: String? = nil,
            askRationale: String? = nil,
            issueSummary: String? = nil,
            customerQuestion: String? = nil,
            draft: String? = nil,
            roundIndex: Int64? = nil,
            teammateInput: String? = nil,
            reviewerAdminId: String? = nil,
            regenerationOutcome: String? = nil,
            revisedDraft: String? = nil,
            outcome: Intercom.HitlEvent.Data.Outcome? = nil,
            approvedDraftType: Intercom.HitlEvent.Data.ApprovedDraftType? = nil,
            finalDraft: String? = nil,
            sentText: String? = nil,
            durationSeconds: Int64? = nil,
            roundsCount: Int64? = nil,
            payloadTruncated: Bool? = nil
        ) {
            self.channel = channel
            self.ruleThresholdPercent = ruleThresholdPercent
            self.confidencePercent = confidencePercent
            self.sharpAsk = sharpAsk
            self.askRationale = askRationale
            self.issueSummary = issueSummary
            self.customerQuestion = customerQuestion
            self.draft = draft
            self.roundIndex = roundIndex
            self.teammateInput = teammateInput
            self.reviewerAdminId = reviewerAdminId
            self.regenerationOutcome = regenerationOutcome
            self.revisedDraft = revisedDraft
            self.outcome = outcome
            self.approvedDraftType = approvedDraftType
            self.finalDraft = finalDraft
            self.sentText = sentText
            self.durationSeconds = durationSeconds
            self.roundsCount = roundsCount
            self.payloadTruncated = payloadTruncated
        }
    }
}
