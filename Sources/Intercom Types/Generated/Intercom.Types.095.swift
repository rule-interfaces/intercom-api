public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Team: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var name: String?
        public var adminIds: [Int64]?
        public var adminPriorityLevel: Intercom.AdminPriorityLevel?
        public var assignmentLimit: Int64?
        public var distributionMethod: String?

        public init(
            type: String? = nil,
            id: String? = nil,
            name: String? = nil,
            adminIds: [Int64]? = nil,
            adminPriorityLevel: Intercom.AdminPriorityLevel? = nil,
            assignmentLimit: Int64? = nil,
            distributionMethod: String? = nil
        ) {
            self.type = type
            self.id = id
            self.name = name
            self.adminIds = adminIds
            self.adminPriorityLevel = adminPriorityLevel
            self.assignmentLimit = assignmentLimit
            self.distributionMethod = distributionMethod
        }
    }
}
