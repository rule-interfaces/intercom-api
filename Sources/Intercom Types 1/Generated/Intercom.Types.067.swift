public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Jobs: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String?
        public var url: String?
        public var status: Intercom.Jobs.Status?
        public var resourceType: String?
        public var resourceId: String?
        public var resourceUrl: String?

        public init(id: String, type: String? = nil, url: String? = nil, status: Intercom.Jobs.Status? = nil, resourceType: String? = nil, resourceId: String? = nil, resourceUrl: String? = nil) {
            self.id = id
            self.type = type
            self.url = url
            self.status = status
            self.resourceType = resourceType
            self.resourceId = resourceId
            self.resourceUrl = resourceUrl
        }
    }
}

extension Intercom.Jobs.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "success": .success
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .success: "success"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Intercom.Jobs {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case success
        case failed
        case other(String)
    }
}
