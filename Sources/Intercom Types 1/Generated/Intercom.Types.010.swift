public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Predicate: Hashable, Sendable, JSON.Coded {
        public var attribute: String?
        public var type: String?
        public var comparison: String?
        public var value: JSON?
        public var predicates: [Intercom.Predicate]?

        public init(attribute: String? = nil, type: String? = nil, comparison: String? = nil, value: JSON? = nil, predicates: [Intercom.Predicate]? = nil) {
            self.attribute = attribute
            self.type = type
            self.comparison = comparison
            self.value = value
            self.predicates = predicates
        }
    }
}
