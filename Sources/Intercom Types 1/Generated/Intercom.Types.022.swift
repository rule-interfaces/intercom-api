public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Folder: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var name: String?
        public var description: String?
        public var emoji: String?
        public var parentFolderId: Int64?
        public var contentCount: Int64?
        public var createdAt: Int64?
        public var updatedAt: Int64?

        public init(
            id: Int64? = nil,
            name: String? = nil,
            description: String? = nil,
            emoji: String? = nil,
            parentFolderId: Int64? = nil,
            contentCount: Int64? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil
        ) {
            self.id = id
            self.name = name
            self.description = description
            self.emoji = emoji
            self.parentFolderId = parentFolderId
            self.contentCount = contentCount
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
