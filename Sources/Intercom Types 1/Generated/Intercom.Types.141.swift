public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminPriorityLevel: Hashable, Sendable, JSON.Coded {
        public var primaryAdminIds: [Int64]?
        public var secondaryAdminIds: [Int64]?

        public init(primaryAdminIds: [Int64]? = nil, secondaryAdminIds: [Int64]? = nil) {
            self.primaryAdminIds = primaryAdminIds
            self.secondaryAdminIds = secondaryAdminIds
        }
    }
}
