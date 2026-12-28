public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartingAfterPaging: Hashable, Sendable, JSON.Coded {
        public var perPage: Int64?
        public var startingAfter: String?

        public init(perPage: Int64? = nil, startingAfter: String? = nil) {
            self.perPage = perPage
            self.startingAfter = startingAfter
        }
    }
}
