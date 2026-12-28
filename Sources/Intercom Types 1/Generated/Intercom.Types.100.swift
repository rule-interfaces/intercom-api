public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupContent: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var name: String?
        public var description: String?

        public init(type: String? = nil, name: String? = nil, description: String? = nil) {
            self.type = type
            self.name = name
            self.description = description
        }
    }
}
