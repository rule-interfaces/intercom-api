public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tags: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var tags: [Intercom.Tag]?

        public init(type: String? = nil, tags: [Intercom.Tag]? = nil) {
            self.type = type
            self.tags = tags
        }
    }
}
