public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateOrUpdateTagRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var id: String?
        public var idsToAdd: [String]?
        public var taggableType: Intercom.CreateOrUpdateTagRequest.TaggableType?

        public init(name: String, id: String? = nil, idsToAdd: [String]? = nil, taggableType: Intercom.CreateOrUpdateTagRequest.TaggableType? = nil) {
            self.name = name
            self.id = id
            self.idsToAdd = idsToAdd
            self.taggableType = taggableType
        }
    }
}

extension Intercom.CreateOrUpdateTagRequest.TaggableType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "company": .company
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .company: "company"
        case .other(let value): value
        }
    }
}

extension Intercom.CreateOrUpdateTagRequest {
    public enum TaggableType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case company
        case other(String)
    }
}
