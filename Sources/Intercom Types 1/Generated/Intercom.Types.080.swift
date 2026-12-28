public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagBasic: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String?
        public var name: String?

        public init(id: String, type: String? = nil, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}
