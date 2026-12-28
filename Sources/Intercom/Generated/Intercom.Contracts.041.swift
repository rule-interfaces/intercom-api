public import Byte
import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.Download.Content {
    public struct DataStep: Sendable {
        package let contract: IntercomContracts.API
        package let jobIdentifier: String
    }
}

extension Intercom.Path.Download.Content {
    public func data(_ jobIdentifier: String) -> Intercom.Path.Download.Content.DataStep { .init(contract: contract, jobIdentifier: jobIdentifier) }
}

extension Intercom.Path.Download.Content.DataStep {
    public func get() async throws(Intercom.Failure) -> [Byte] { try await self.contract.download.content.data.get(jobIdentifier: self.jobIdentifier) }
}
