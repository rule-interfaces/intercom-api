public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfficeHoursTimeInterval: Hashable, Sendable, JSON.Coded {
        public var startMinute: Int64?
        public var endMinute: Int64?
        public var dayOfWeek: Int64?

        public init(startMinute: Int64? = nil, endMinute: Int64? = nil, dayOfWeek: Int64? = nil) {
            self.startMinute = startMinute
            self.endMinute = endMinute
            self.dayOfWeek = dayOfWeek
        }
    }
}
