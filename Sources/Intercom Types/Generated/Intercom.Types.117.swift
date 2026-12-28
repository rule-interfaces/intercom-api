public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationStatistics: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var timeToAssignment: Int64?
        public var timeToAdminReply: Int64?
        public var timeToFirstClose: Int64?
        public var timeToLastClose: Int64?
        public var medianTimeToReply: Int64?
        public var firstContactReplyAt: Int64?
        public var firstAssignmentAt: Int64?
        public var firstAdminReplyAt: Int64?
        public var firstCloseAt: Int64?
        public var lastAssignmentAt: Int64?
        public var lastAssignmentAdminReplyAt: Int64?
        public var lastContactReplyAt: Int64?
        public var lastAdminReplyAt: Int64?
        public var lastCloseAt: Int64?
        public var lastClosedById: String?
        public var countReopens: Int64?
        public var countAssignments: Int64?
        public var countConversationParts: Int64?
        public var assignedTeamFirstResponseTime: [Intercom.ConversationResponseTime]?
        public var assignedTeamFirstResponseTimeInOfficeHours: [Intercom.ConversationResponseTime]?
        public var handlingTime: Int64?
        public var adjustedHandlingTime: Int64?

        public init(
            type: String? = nil,
            timeToAssignment: Int64? = nil,
            timeToAdminReply: Int64? = nil,
            timeToFirstClose: Int64? = nil,
            timeToLastClose: Int64? = nil,
            medianTimeToReply: Int64? = nil,
            firstContactReplyAt: Int64? = nil,
            firstAssignmentAt: Int64? = nil,
            firstAdminReplyAt: Int64? = nil,
            firstCloseAt: Int64? = nil,
            lastAssignmentAt: Int64? = nil,
            lastAssignmentAdminReplyAt: Int64? = nil,
            lastContactReplyAt: Int64? = nil,
            lastAdminReplyAt: Int64? = nil,
            lastCloseAt: Int64? = nil,
            lastClosedById: String? = nil,
            countReopens: Int64? = nil,
            countAssignments: Int64? = nil,
            countConversationParts: Int64? = nil,
            assignedTeamFirstResponseTime: [Intercom.ConversationResponseTime]? = nil,
            assignedTeamFirstResponseTimeInOfficeHours: [Intercom.ConversationResponseTime]? = nil,
            handlingTime: Int64? = nil,
            adjustedHandlingTime: Int64? = nil
        ) {
            self.type = type
            self.timeToAssignment = timeToAssignment
            self.timeToAdminReply = timeToAdminReply
            self.timeToFirstClose = timeToFirstClose
            self.timeToLastClose = timeToLastClose
            self.medianTimeToReply = medianTimeToReply
            self.firstContactReplyAt = firstContactReplyAt
            self.firstAssignmentAt = firstAssignmentAt
            self.firstAdminReplyAt = firstAdminReplyAt
            self.firstCloseAt = firstCloseAt
            self.lastAssignmentAt = lastAssignmentAt
            self.lastAssignmentAdminReplyAt = lastAssignmentAdminReplyAt
            self.lastContactReplyAt = lastContactReplyAt
            self.lastAdminReplyAt = lastAdminReplyAt
            self.lastCloseAt = lastCloseAt
            self.lastClosedById = lastClosedById
            self.countReopens = countReopens
            self.countAssignments = countAssignments
            self.countConversationParts = countConversationParts
            self.assignedTeamFirstResponseTime = assignedTeamFirstResponseTime
            self.assignedTeamFirstResponseTimeInOfficeHours = assignedTeamFirstResponseTimeInOfficeHours
            self.handlingTime = handlingTime
            self.adjustedHandlingTime = adjustedHandlingTime
        }
    }
}
