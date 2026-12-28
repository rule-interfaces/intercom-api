public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationResponseTime: Hashable, Sendable, JSON.Coded {
        public var teamId: Int64?
        public var teamName: String?
        public var responseTime: Int64?

        public init(teamId: Int64? = nil, teamName: String? = nil, responseTime: Int64? = nil) {
            self.teamId = teamId
            self.teamName = teamName
            self.responseTime = responseTime
        }
    }
}
