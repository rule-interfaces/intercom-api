import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Jobs {
    public struct Job: Sendable {
        package let contract: IntercomContracts.API
        package let jobId: String
    }
}

extension Intercom.Path.Jobs {
    public func job(_ jobId: String) -> Intercom.Path.Jobs.Job { .init(contract: contract, jobId: jobId) }
}

extension Intercom.Path.Jobs.Job {
    public func get() async throws(Intercom.Failure) -> Intercom.Jobs { try await self.contract.jobs.status.get(jobId: self.jobId) }
}
