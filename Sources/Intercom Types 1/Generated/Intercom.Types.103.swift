public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Translation: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var locale: String?

        public init(name: String? = nil, description: String? = nil, locale: String? = nil) {
            self.name = name
            self.description = description
            self.locale = locale
        }
    }
}
