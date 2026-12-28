public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiTopicSubtopic: Hashable, Sendable, JSON.Coded {
        public var topicName: String?
        public var subtopicName: String?
        public var id: Int64?

        public init(topicName: String? = nil, subtopicName: String? = nil, id: Int64? = nil) {
            self.topicName = topicName
            self.subtopicName = subtopicName
            self.id = id
        }
    }
}
