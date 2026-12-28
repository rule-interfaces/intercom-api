public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivityLogMetadata: Hashable, Sendable, JSON.Coded {
        public var signInMethod: String?
        public var externalId: String?
        public var awayMode: Bool?
        public var awayStatusReason: String?
        public var reassignConversations: Bool?
        public var source: String?
        public var autoChanged: String?
        public var updateBy: Int64?
        public var updateByName: String?
        public var previousState: String?
        public var newState: String?
        public var thresholdMinutes: Int64?
        public var lastActivityAt: Int64?
        public var auto: Bool?
        public var settingType: String?
        public var changes: [String: Intercom.ActivityLogMetadata.Changes]?
        public var conversationAssignmentLimit: Int64?
        public var ticketAssignmentLimit: Int64?
        public var team: Intercom.ActivityLogMetadata.Team?
        public var teamAssignmentLimit: Int64?
        public var enabled: Bool?
        public var mode: String?
        public var consentId: Int64?
        public var expiredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var before: JSON?
        public var after: JSON?

        public init(
            signInMethod: String? = nil,
            externalId: String? = nil,
            awayMode: Bool? = nil,
            awayStatusReason: String? = nil,
            reassignConversations: Bool? = nil,
            source: String? = nil,
            autoChanged: String? = nil,
            updateBy: Int64? = nil,
            updateByName: String? = nil,
            previousState: String? = nil,
            newState: String? = nil,
            thresholdMinutes: Int64? = nil,
            lastActivityAt: Int64? = nil,
            auto: Bool? = nil,
            settingType: String? = nil,
            changes: [String: Intercom.ActivityLogMetadata.Changes]? = nil,
            conversationAssignmentLimit: Int64? = nil,
            ticketAssignmentLimit: Int64? = nil,
            team: Intercom.ActivityLogMetadata.Team? = nil,
            teamAssignmentLimit: Int64? = nil,
            enabled: Bool? = nil,
            mode: String? = nil,
            consentId: Int64? = nil,
            expiredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            before: JSON? = nil,
            after: JSON? = nil
        ) {
            self.signInMethod = signInMethod
            self.externalId = externalId
            self.awayMode = awayMode
            self.awayStatusReason = awayStatusReason
            self.reassignConversations = reassignConversations
            self.source = source
            self.autoChanged = autoChanged
            self.updateBy = updateBy
            self.updateByName = updateByName
            self.previousState = previousState
            self.newState = newState
            self.thresholdMinutes = thresholdMinutes
            self.lastActivityAt = lastActivityAt
            self.auto = auto
            self.settingType = settingType
            self.changes = changes
            self.conversationAssignmentLimit = conversationAssignmentLimit
            self.ticketAssignmentLimit = ticketAssignmentLimit
            self.team = team
            self.teamAssignmentLimit = teamAssignmentLimit
            self.enabled = enabled
            self.mode = mode
            self.consentId = consentId
            self.expiredAt = expiredAt
            self.before = before
            self.after = after
        }
    }
}

extension Intercom.ActivityLogMetadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Changes: Hashable, Sendable, JSON.Coded {
        public var before: JSON?
        public var after: JSON?

        public init(before: JSON? = nil, after: JSON? = nil) {
            self.before = before
            self.after = after
        }
    }
}

extension Intercom.ActivityLogMetadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Team: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var name: String?

        public init(id: Int64? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}
