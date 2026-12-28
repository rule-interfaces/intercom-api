public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagCreateResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String?
        public var name: String?
        public var archived: Bool?
        public var users: [Intercom.TagCreateResponse.Users]?
        public var companies: [Intercom.TagCreateResponse.Companies]?

        public init(
            id: String,
            type: String? = nil,
            name: String? = nil,
            archived: Bool? = nil,
            users: [Intercom.TagCreateResponse.Users]? = nil,
            companies: [Intercom.TagCreateResponse.Companies]? = nil
        ) {
            self.id = id
            self.type = type
            self.name = name
            self.archived = archived
            self.users = users
            self.companies = companies
        }
    }
}

extension Intercom.TagCreateResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Users: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var tagged: Bool?

        public init(id: String? = nil, tagged: Bool? = nil) {
            self.id = id
            self.tagged = tagged
        }
    }
}

extension Intercom.TagCreateResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Companies: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var tagged: Bool?

        public init(id: String? = nil, tagged: Bool? = nil) {
            self.id = id
            self.tagged = tagged
        }
    }
}
