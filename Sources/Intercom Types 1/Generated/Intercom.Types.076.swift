public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SlaRule: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var name: String?
        public var createdAt: Int64?
        public var updatedAt: Int64?
        public var archived: Bool?
        public var archivedAt: Int64?
        public var firstReplyTimeInSeconds: Int64?
        public var nextReplyTimeInSeconds: Int64?
        public var timeToCloseInSeconds: Int64?
        public var resolutionTimeInSeconds: Int64?
        public var speedOfAnswerInSeconds: Int64?
        public var officeHoursScheduleId: String?
        public var pauseOnWaitingOnCustomer: Bool?
        public var pauseOnSnooze: Bool?

        public init(
            type: String? = nil,
            id: String? = nil,
            name: String? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil,
            archived: Bool? = nil,
            archivedAt: Int64? = nil,
            firstReplyTimeInSeconds: Int64? = nil,
            nextReplyTimeInSeconds: Int64? = nil,
            timeToCloseInSeconds: Int64? = nil,
            resolutionTimeInSeconds: Int64? = nil,
            speedOfAnswerInSeconds: Int64? = nil,
            officeHoursScheduleId: String? = nil,
            pauseOnWaitingOnCustomer: Bool? = nil,
            pauseOnSnooze: Bool? = nil
        ) {
            self.type = type
            self.id = id
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.archived = archived
            self.archivedAt = archivedAt
            self.firstReplyTimeInSeconds = firstReplyTimeInSeconds
            self.nextReplyTimeInSeconds = nextReplyTimeInSeconds
            self.timeToCloseInSeconds = timeToCloseInSeconds
            self.resolutionTimeInSeconds = resolutionTimeInSeconds
            self.speedOfAnswerInSeconds = speedOfAnswerInSeconds
            self.officeHoursScheduleId = officeHoursScheduleId
            self.pauseOnWaitingOnCustomer = pauseOnWaitingOnCustomer
            self.pauseOnSnooze = pauseOnSnooze
        }
    }
}
