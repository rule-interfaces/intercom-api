public import Coder
public import IETF_RFC_3339
public import Intercom_Types_1
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfficeHoursException: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var officeHoursScheduleId: String?
        public var exceptionDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var exceptionType: Intercom.OfficeHoursException.ExceptionType?
        public var name: String?
        public var timeIntervals: [Intercom.OfficeHoursTimeInterval]?
        public var recurringAnnually: Bool?
        public var createdAt: Int64?
        public var updatedAt: Int64?

        public init(
            type: String? = nil,
            id: String? = nil,
            officeHoursScheduleId: String? = nil,
            exceptionDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            exceptionType: Intercom.OfficeHoursException.ExceptionType? = nil,
            name: String? = nil,
            timeIntervals: [Intercom.OfficeHoursTimeInterval]? = nil,
            recurringAnnually: Bool? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil
        ) {
            self.type = type
            self.id = id
            self.officeHoursScheduleId = officeHoursScheduleId
            self.exceptionDate = exceptionDate
            self.exceptionType = exceptionType
            self.name = name
            self.timeIntervals = timeIntervals
            self.recurringAnnually = recurringAnnually
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Intercom.OfficeHoursException.ExceptionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "closed": .closed
            case "custom_hours": .customHours
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .closed: "closed"
        case .customHours: "custom_hours"
        case .other(let value): value
        }
    }
}

extension Intercom.OfficeHoursException {
    public enum ExceptionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case closed
        case customHours
        case other(String)
    }
}
