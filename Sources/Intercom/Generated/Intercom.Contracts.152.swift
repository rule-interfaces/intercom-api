public import Coder
public import IETF_RFC_3339
public import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.OfficeHoursSchedule {
    public struct OfficeHoursExceptions: Sendable {
        package let contract: IntercomContracts.API
        package let officeHoursScheduleId: String
    }
}

extension Intercom.Path.OfficeHoursSchedule {
    public var officeHoursExceptions: Intercom.Path.OfficeHoursSchedule.OfficeHoursExceptions { .init(contract: contract, officeHoursScheduleId: officeHoursScheduleId) }
}

extension Intercom.Path.OfficeHoursSchedule.OfficeHoursExceptions {
    public func get() async throws(Intercom.Failure) -> Intercom.OfficeHoursExceptionList {
        try await self.contract.officeHoursSchedules.officeHoursExceptions.get(officeHoursScheduleId: self.officeHoursScheduleId)
    }

    public func create(
        exceptionDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        exceptionType: IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.Request.Create.ExceptionType,
        name: String? = nil,
        timeIntervals: [Intercom.OfficeHoursTimeInterval]? = nil,
        recurringAnnually: Bool? = nil
    ) async throws(Intercom.Failure) -> Intercom.OfficeHoursException {
        try await self.contract.officeHoursSchedules.officeHoursExceptions.create(
            officeHoursScheduleId: self.officeHoursScheduleId,
            IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.Request.Create(
                exceptionDate: exceptionDate,
                exceptionType: exceptionType,
                name: name,
                timeIntervals: timeIntervals,
                recurringAnnually: recurringAnnually
            )
        )
    }
}
