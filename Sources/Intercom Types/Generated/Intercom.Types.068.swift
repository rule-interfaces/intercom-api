public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamHandlingSegmentList: Hashable, Sendable, JSON.Coded {
        public var teamHandlingSegments: [Intercom.TeamHandlingSegment]?

        public init(teamHandlingSegments: [Intercom.TeamHandlingSegment]? = nil) {
            self.teamHandlingSegments = teamHandlingSegments
        }
    }
}
