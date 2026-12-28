public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataConnector: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var name: String?
        public var description: String?
        public var internalDescription: String?
        public var state: Intercom.DataConnector.State?
        public var httpMethod: Intercom.DataConnector.HttpMethod?
        public var enforceAuth: Bool?
        public var directFinUsage: Bool?
        public var createdByAdminId: String?
        public var updatedByAdminId: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var executionResultsUrl: String?

        public init(
            type: String? = nil,
            id: String? = nil,
            name: String? = nil,
            description: String? = nil,
            internalDescription: String? = nil,
            state: Intercom.DataConnector.State? = nil,
            httpMethod: Intercom.DataConnector.HttpMethod? = nil,
            enforceAuth: Bool? = nil,
            directFinUsage: Bool? = nil,
            createdByAdminId: String? = nil,
            updatedByAdminId: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            executionResultsUrl: String? = nil
        ) {
            self.type = type
            self.id = id
            self.name = name
            self.description = description
            self.internalDescription = internalDescription
            self.state = state
            self.httpMethod = httpMethod
            self.enforceAuth = enforceAuth
            self.directFinUsage = directFinUsage
            self.createdByAdminId = createdByAdminId
            self.updatedByAdminId = updatedByAdminId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.executionResultsUrl = executionResultsUrl
        }
    }
}

extension Intercom.DataConnector.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "live": .live
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .live: "live"
        case .other(let value): value
        }
    }
}

extension Intercom.DataConnector.HttpMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "get": .get
            case "post": .post
            case "put": .put
            case "delete": .delete
            case "patch": .patch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "get"
        case .post: "post"
        case .put: "put"
        case .delete: "delete"
        case .patch: "patch"
        case .other(let value): value
        }
    }
}

extension Intercom.DataConnector {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case live
        case other(String)
    }
}

extension Intercom.DataConnector {
    public enum HttpMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case put
        case delete
        case patch
        case other(String)
    }
}
