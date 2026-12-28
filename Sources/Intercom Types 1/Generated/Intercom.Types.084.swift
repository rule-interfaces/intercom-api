public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagMultipleUsersRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var users: [Intercom.TagMultipleUsersRequest.Users]

        public init(name: String, users: [Intercom.TagMultipleUsersRequest.Users]) {
            self.name = name
            self.users = users
        }
    }
}

extension Intercom.TagMultipleUsersRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Users: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var userId: String?
        public var email: String?
        public var untag: Bool?

        public init(id: String? = nil, userId: String? = nil, email: String? = nil, untag: Bool? = nil) {
            self.id = id
            self.userId = userId
            self.email = email
            self.untag = untag
        }
    }
}
