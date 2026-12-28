public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamMetric: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var adminId: String?
        public var open: Int64?
        public var idle: Int64?
        public var snoozed: Int64?

        public init(type: String? = nil, adminId: String? = nil, open: Int64? = nil, idle: Int64? = nil, snoozed: Int64? = nil) {
            self.type = type
            self.adminId = adminId
            self.open = open
            self.idle = idle
            self.snoozed = snoozed
        }
    }
}
