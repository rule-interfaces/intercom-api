public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NewsfeedAssignment: Hashable, Sendable, JSON.Coded {
        public var newsfeedId: Int64?
        public var publishedAt: Int64?

        public init(newsfeedId: Int64? = nil, publishedAt: Int64? = nil) {
            self.newsfeedId = newsfeedId
            self.publishedAt = publishedAt
        }
    }
}
