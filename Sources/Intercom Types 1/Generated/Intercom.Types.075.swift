public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Segment: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var name: String?
        public var createdAt: Int64?
        public var updatedAt: Int64?
        public var personType: Intercom.Segment.PersonType?
        public var count: Int64?

        public init(
            type: String? = nil,
            id: String? = nil,
            name: String? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil,
            personType: Intercom.Segment.PersonType? = nil,
            count: Int64? = nil
        ) {
            self.type = type
            self.id = id
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.personType = personType
            self.count = count
        }
    }
}

extension Intercom.Segment.PersonType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact": .contact
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contact: "contact"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension Intercom.Segment {
    public enum PersonType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contact
        case user
        case other(String)
    }
}
