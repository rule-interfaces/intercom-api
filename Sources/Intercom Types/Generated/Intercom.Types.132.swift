public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MergePreviewSummary: Hashable, Sendable, JSON.Coded {
        public var attributeChanges: Intercom.MergePreviewAttributeChanges?
        public var reassignments: Intercom.MergePreviewReassignments?

        public init(attributeChanges: Intercom.MergePreviewAttributeChanges? = nil, reassignments: Intercom.MergePreviewReassignments? = nil) {
            self.attributeChanges = attributeChanges
            self.reassignments = reassignments
        }
    }
}
