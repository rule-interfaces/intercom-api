import Intercom_Contracts_2
public import Intercom_Types

extension Intercom.Path {
    public struct Segments: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var segments: Intercom.Path.Segments { .init(contract: contract) }
}

extension Intercom.Path.Segments {
    public func get(includeCount: Bool? = nil, type: String? = nil) async throws(Intercom.Failure) -> Intercom.SegmentList {
        try await self.contract.segments.get(IntercomContracts2.Segments.Request.GetQuery(includeCount: includeCount, type: type))
    }
}
