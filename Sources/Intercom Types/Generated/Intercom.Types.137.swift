public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationScorecardNote: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var createdAt: Int64?
        public var updatedAt: Int64?
        public var author: Intercom.ConversationScorecardNoteAuthor?
        public var body: String?

        public init(id: String? = nil, createdAt: Int64? = nil, updatedAt: Int64? = nil, author: Intercom.ConversationScorecardNoteAuthor? = nil, body: String? = nil) {
            self.id = id
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.author = author
            self.body = body
        }
    }
}
