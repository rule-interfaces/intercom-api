public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompanyNote: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var url: String?
        public var body: String?

        public init(type: String? = nil, id: String? = nil, url: String? = nil, body: String? = nil) {
            self.type = type
            self.id = id
            self.url = url
            self.body = body
        }
    }
}
