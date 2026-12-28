public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OfficeHoursSchedules: OfficeHoursSchedules.Interface, Sendable {
        public protocol Interface {
            var officeHoursExceptions: IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions { get }
            func get() async throws(Intercom.Failure) -> Intercom.OfficeHoursScheduleList
            func create(_ request: IntercomContracts1.OfficeHoursSchedules.Request.Create) async throws(Intercom.Failure) -> Intercom.OfficeHoursSchedule
            func get(officeHoursScheduleId: String) async throws(Intercom.Failure) -> Intercom.OfficeHoursSchedule
            func update(officeHoursScheduleId: String, _ request: IntercomContracts1.OfficeHoursSchedules.Request.Update) async throws(Intercom.Failure) -> Intercom.OfficeHoursSchedule
            func delete(officeHoursScheduleId: String) async throws(Intercom.Failure) -> IntercomContracts1.OfficeHoursSchedules.Reply.Delete
        }
    }
}

extension IntercomContracts1.OfficeHoursSchedules: HTTP.Interface {}

extension IntercomContracts1.OfficeHoursSchedules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "office_hours_schedules"
    }
}

extension IntercomContracts1.OfficeHoursSchedules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "office_hours_schedules"
        HTTP.Body.json(IntercomContracts1.OfficeHoursSchedules.Request.Create.self)
    }
}

extension IntercomContracts1.OfficeHoursSchedules.GetOfficeHoursScheduleId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "office_hours_schedules"
        \.officeHoursScheduleId
    }
}

extension IntercomContracts1.OfficeHoursSchedules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "office_hours_schedules"
        \.officeHoursScheduleId
        HTTP.Body.json(IntercomContracts1.OfficeHoursSchedules.Request.Update.self)
    }
}

extension IntercomContracts1.OfficeHoursSchedules.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "office_hours_schedules"
        \.officeHoursScheduleId
    }
}

extension IntercomContracts1.OfficeHoursSchedules {
    public enum Request {}
}

extension IntercomContracts1.OfficeHoursSchedules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var timeIntervals: [Intercom.OfficeHoursTimeInterval]
        public var timeZoneName: String?

        public init(name: String, timeIntervals: [Intercom.OfficeHoursTimeInterval], timeZoneName: String? = nil) {
            self.name = name
            self.timeIntervals = timeIntervals
            self.timeZoneName = timeZoneName
        }
    }
}

extension IntercomContracts1.OfficeHoursSchedules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var timeZoneName: String?
        public var timeIntervals: [Intercom.OfficeHoursTimeInterval]?

        public init(name: String? = nil, timeZoneName: String? = nil, timeIntervals: [Intercom.OfficeHoursTimeInterval]? = nil) {
            self.name = name
            self.timeZoneName = timeZoneName
            self.timeIntervals = timeIntervals
        }
    }
}

extension IntercomContracts1.OfficeHoursSchedules {
    public enum Reply {}
}

extension IntercomContracts1.OfficeHoursSchedules.Reply {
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
