public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MergePreviewAttributeChanges: Hashable, Sendable, JSON.Coded {
        public var attributes: [Intercom.MergePreviewAttributeChange]?
        public var totalCount: Int64?

        public init(attributes: [Intercom.MergePreviewAttributeChange]? = nil, totalCount: Int64? = nil) {
            self.attributes = attributes
            self.totalCount = totalCount
        }
    }
}
