public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataEventSummaryItem: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var first: String?
        public var last: String?
        public var count: Int64?
        public var description: String?

        public init(name: String? = nil, first: String? = nil, last: String? = nil, count: Int64? = nil, description: String? = nil) {
            self.name = name
            self.first = first
            self.last = last
            self.count = count
            self.description = description
        }
    }
}
