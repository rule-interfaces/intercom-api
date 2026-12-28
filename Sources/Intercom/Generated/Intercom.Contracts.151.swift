public import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path {
    public struct OfficeHoursSchedule: Sendable {
        package let contract: IntercomContracts.API
        package let officeHoursScheduleId: String
    }
}

extension Intercom.Path {
    public func officeHoursSchedule(_ officeHoursScheduleId: String) -> Intercom.Path.OfficeHoursSchedule { .init(contract: contract, officeHoursScheduleId: officeHoursScheduleId) }
}

extension Intercom.Path.OfficeHoursSchedule {
    public func get() async throws(Intercom.Failure) -> Intercom.OfficeHoursSchedule { try await self.contract.officeHoursSchedules.get(officeHoursScheduleId: self.officeHoursScheduleId) }

    public func update(name: String? = nil, timeZoneName: String? = nil, timeIntervals: [Intercom.OfficeHoursTimeInterval]? = nil) async throws(Intercom.Failure) -> Intercom.OfficeHoursSchedule {
        try await self.contract.officeHoursSchedules.update(
            officeHoursScheduleId: self.officeHoursScheduleId,
            IntercomContracts1.OfficeHoursSchedules.Request.Update(name: name, timeZoneName: timeZoneName, timeIntervals: timeIntervals)
        )
    }

    public func delete() async throws(Intercom.Failure) -> IntercomContracts1.OfficeHoursSchedules.Reply.Delete {
        try await self.contract.officeHoursSchedules.delete(officeHoursScheduleId: self.officeHoursScheduleId)
    }
}
