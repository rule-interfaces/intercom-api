import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path {
    public struct Segment: Sendable {
        package let contract: IntercomContracts.API
        package let segmentId: String
    }
}

extension Intercom.Path {
    public func segment(_ segmentId: String) -> Intercom.Path.Segment { .init(contract: contract, segmentId: segmentId) }
}

extension Intercom.Path.Segment {
    public func get(includeCount: Bool? = nil) async throws(Intercom.Failure) -> Intercom.Segment {
        try await self.contract.segments.get(segmentId: self.segmentId, IntercomContracts2.Segments.Request.GetSegmentIdQuery(includeCount: includeCount))
    }
}
