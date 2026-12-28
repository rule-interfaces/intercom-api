public import Coder
public import IETF_RFC_3339
public import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.OfficeHoursSchedule {
    public struct OfficeHoursException: Sendable {
        package let contract: IntercomContracts.API
        package let officeHoursScheduleId: String
        package let id: String
    }
}

extension Intercom.Path.OfficeHoursSchedule {
    public func officeHoursException(_ id: String) -> Intercom.Path.OfficeHoursSchedule.OfficeHoursException { .init(contract: contract, officeHoursScheduleId: officeHoursScheduleId, id: id) }
}

extension Intercom.Path.OfficeHoursSchedule.OfficeHoursException {
    public func get() async throws(Intercom.Failure) -> Intercom.OfficeHoursException {
        try await self.contract.officeHoursSchedules.officeHoursExceptions.get(officeHoursScheduleId: self.officeHoursScheduleId, id: self.id)
    }

    public func update(
        exceptionDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        exceptionType: IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.Request.Update.ExceptionType? = nil,
        name: String? = nil,
        timeIntervals: [Intercom.OfficeHoursTimeInterval]? = nil,
        recurringAnnually: Bool? = nil
    ) async throws(Intercom.Failure) -> Intercom.OfficeHoursException {
        try await self.contract.officeHoursSchedules.officeHoursExceptions.update(
            officeHoursScheduleId: self.officeHoursScheduleId,
            id: self.id,
            IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.Request.Update(
                exceptionDate: exceptionDate,
                exceptionType: exceptionType,
                name: name,
                timeIntervals: timeIntervals,
                recurringAnnually: recurringAnnually
            )
        )
    }

    public func delete() async throws(Intercom.Failure) -> IntercomContracts1.OfficeHoursSchedules.OfficeHoursExceptions.Reply.Delete {
        try await self.contract.officeHoursSchedules.officeHoursExceptions.delete(officeHoursScheduleId: self.officeHoursScheduleId, id: self.id)
    }
}
