import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path {
    public struct OfficeHoursSchedules: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var officeHoursSchedules: Intercom.Path.OfficeHoursSchedules { .init(contract: contract) }
}

extension Intercom.Path.OfficeHoursSchedules {
    public func get() async throws(Intercom.Failure) -> Intercom.OfficeHoursScheduleList { try await self.contract.officeHoursSchedules.get() }

    public func create(name: String, timeIntervals: [Intercom.OfficeHoursTimeInterval], timeZoneName: String? = nil) async throws(Intercom.Failure) -> Intercom.OfficeHoursSchedule {
        try await self.contract.officeHoursSchedules.create(IntercomContracts1.OfficeHoursSchedules.Request.Create(name: name, timeIntervals: timeIntervals, timeZoneName: timeZoneName))
    }
}
