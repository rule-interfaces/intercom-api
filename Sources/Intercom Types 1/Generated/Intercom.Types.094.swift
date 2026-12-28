public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPriorityLevel: Hashable, Sendable, JSON.Coded {
        public var primaryTeamIds: [Int64]?
        public var secondaryTeamIds: [Int64]?

        public init(primaryTeamIds: [Int64]? = nil, secondaryTeamIds: [Int64]? = nil) {
            self.primaryTeamIds = primaryTeamIds
            self.secondaryTeamIds = secondaryTeamIds
        }
    }
}
