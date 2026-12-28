public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentBulkActionResponse: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var status: String?

        public init(type: String? = nil, status: String? = nil) {
            self.type = type
            self.status = status
        }
    }
}
