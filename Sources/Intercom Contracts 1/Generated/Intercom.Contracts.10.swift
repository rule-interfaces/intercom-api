public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension IntercomContracts1.OfficeHoursSchedules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OfficeHoursExceptions: OfficeHoursExceptions.Interface, Sendable {
        public protocol Interface {
            func get(officeHoursScheduleId: String, id: String) async throws(Intercom.Failure) -> Intercom.OfficeHoursException
            func update(
                officeHoursScheduleId: String,
                id: String,
                _ request: IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.Request.Update
            ) async throws(Intercom.Failure) -> Intercom.OfficeHoursException
            func delete(officeHoursScheduleId: String, id: String) async throws(Intercom.Failure) -> IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.Reply.Delete
            func get(officeHoursScheduleId: String) async throws(Intercom.Failure) -> Intercom.OfficeHoursExceptionList
            func create(
                officeHoursScheduleId: String,
                _ request: IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.Request.Create
            ) async throws(Intercom.Failure) -> Intercom.OfficeHoursException
        }
    }
}

extension IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions: HTTP.Interface {}

extension IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.GetOfficeHoursScheduleIdId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "office_hours_schedules"
        \.officeHoursScheduleId
        "office_hours_exceptions"
        \.id
    }
}

extension IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "office_hours_schedules"
        \.officeHoursScheduleId
        "office_hours_exceptions"
        \.id
        HTTP.Body.json(IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.Request.Update.self)
    }
}

extension IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "office_hours_schedules"
        \.officeHoursScheduleId
        "office_hours_exceptions"
        \.id
    }
}

extension IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.GetOfficeHoursScheduleId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "office_hours_schedules"
        \.officeHoursScheduleId
        "office_hours_exceptions"
    }
}

extension IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "office_hours_schedules"
        \.officeHoursScheduleId
        "office_hours_exceptions"
        HTTP.Body.json(IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.Request.Create.self)
    }
}

extension IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions {
    public enum Request {}
}

extension IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var exceptionDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var exceptionType: IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.Request.Update.ExceptionType?
        public var name: String?
        public var timeIntervals: [Intercom.OfficeHoursTimeInterval]?
        public var recurringAnnually: Bool?

        public init(
            exceptionDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            exceptionType: IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.Request.Update.ExceptionType? = nil,
            name: String? = nil,
            timeIntervals: [Intercom.OfficeHoursTimeInterval]? = nil,
            recurringAnnually: Bool? = nil
        ) {
            self.exceptionDate = exceptionDate
            self.exceptionType = exceptionType
            self.name = name
            self.timeIntervals = timeIntervals
            self.recurringAnnually = recurringAnnually
        }
    }
}

extension IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var exceptionDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var exceptionType: IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.Request.Create.ExceptionType
        public var name: String?
        public var timeIntervals: [Intercom.OfficeHoursTimeInterval]?
        public var recurringAnnually: Bool?

        public init(
            exceptionDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            exceptionType: IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.Request.Create.ExceptionType,
            name: String? = nil,
            timeIntervals: [Intercom.OfficeHoursTimeInterval]? = nil,
            recurringAnnually: Bool? = nil
        ) {
            self.exceptionDate = exceptionDate
            self.exceptionType = exceptionType
            self.name = name
            self.timeIntervals = timeIntervals
            self.recurringAnnually = recurringAnnually
        }
    }
}

extension IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions {
    public enum Reply {}
}

extension IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var object: String?
        public var deleted: Bool?

        public init(id: String? = nil, object: String? = nil, deleted: Bool? = nil) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}

extension IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.Request.Update.ExceptionType {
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

extension IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.Request.Update {
    public enum ExceptionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case closed
        case customHours
        case other(String)
    }
}

extension IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.Request.Create.ExceptionType {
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

extension IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.Request.Create {
    public enum ExceptionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case closed
        case customHours
        case other(String)
    }
}
