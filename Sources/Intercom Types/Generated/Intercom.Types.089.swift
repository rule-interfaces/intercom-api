public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SegmentList: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var segments: [Intercom.Segment]?

        public init(type: String? = nil, segments: [Intercom.Segment]? = nil) {
            self.type = type
            self.segments = segments
        }
    }
}
