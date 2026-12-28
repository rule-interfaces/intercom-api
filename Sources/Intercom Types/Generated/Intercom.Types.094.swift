public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamList: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var teams: [Intercom.Team]?

        public init(type: String? = nil, teams: [Intercom.Team]? = nil) {
            self.type = type
            self.teams = teams
        }
    }
}
