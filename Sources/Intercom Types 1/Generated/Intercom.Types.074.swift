public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedNoteObject: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var deleted: Bool?

        public init(id: String? = nil, type: String? = nil, deleted: Bool? = nil) {
            self.id = id
            self.type = type
            self.deleted = deleted
        }
    }
}
