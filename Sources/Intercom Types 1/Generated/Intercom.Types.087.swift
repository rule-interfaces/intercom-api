public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationAttachmentFiles: Hashable, Sendable, JSON.Coded {
        public var contentType: String?
        public var data: String?
        public var name: String?

        public init(contentType: String? = nil, data: String? = nil, name: String? = nil) {
            self.contentType = contentType
            self.data = data
            self.name = name
        }
    }
}
