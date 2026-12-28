public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Audience: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var name: String?
        public var predicates: [Intercom.Predicate]?
        public var rolePredicates: [Intercom.Predicate]?
        public var createdAt: Int64?
        public var updatedAt: Int64?

        public init(
            type: String? = nil,
            id: String? = nil,
            name: String? = nil,
            predicates: [Intercom.Predicate]? = nil,
            rolePredicates: [Intercom.Predicate]? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil
        ) {
            self.type = type
            self.id = id
            self.name = name
            self.predicates = predicates
            self.rolePredicates = rolePredicates
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
