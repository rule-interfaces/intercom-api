public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfficeHoursSchedule: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var name: String?
        public var timeZoneName: String?
        public var timeIntervals: [Intercom.OfficeHoursTimeInterval]?
        public var twentyFourSeven: Bool?
        public var createdAt: Int64?
        public var updatedAt: Int64?

        public init(
            type: String? = nil,
            id: String? = nil,
            name: String? = nil,
            timeZoneName: String? = nil,
            timeIntervals: [Intercom.OfficeHoursTimeInterval]? = nil,
            twentyFourSeven: Bool? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil
        ) {
            self.type = type
            self.id = id
            self.name = name
            self.timeZoneName = timeZoneName
            self.timeIntervals = timeIntervals
            self.twentyFourSeven = twentyFourSeven
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
