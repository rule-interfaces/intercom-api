public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tag: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var name: String?
        public var archived: Bool?
        public var appliedAt: Int64?
        public var appliedBy: Intercom.Tag.AppliedBy?

        public init(type: String? = nil, id: String? = nil, name: String? = nil, archived: Bool? = nil, appliedAt: Int64? = nil, appliedBy: Intercom.Tag.AppliedBy? = nil) {
            self.type = type
            self.id = id
            self.name = name
            self.archived = archived
            self.appliedAt = appliedAt
            self.appliedBy = appliedBy
        }
    }
}

extension Intercom.Tag {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppliedBy: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?

        public init(type: String? = nil, id: String? = nil) {
            self.type = type
            self.id = id
        }
    }
}
