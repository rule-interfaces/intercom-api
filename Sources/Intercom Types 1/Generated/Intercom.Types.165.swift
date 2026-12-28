public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailAddressHeader: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var emailAddress: String?
        public var name: String?

        public init(type: String? = nil, emailAddress: String? = nil, name: String? = nil) {
            self.type = type
            self.emailAddress = emailAddress
            self.name = name
        }
    }
}
