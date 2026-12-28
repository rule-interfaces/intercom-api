public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentImportSource: Hashable, Sendable, JSON.Coded {
        public let type: Intercom.ContentImportSource.TypeValue
        public var id: Int64
        public var lastSyncedAt: Int64
        public var syncBehavior: Intercom.ContentImportSource.SyncBehavior
        public var status: Intercom.ContentImportSource.Status
        public var url: String
        public var createdAt: Int64
        public var updatedAt: Int64
        public var audienceIds: [Int64]?

        public init(
            id: Int64,
            lastSyncedAt: Int64,
            syncBehavior: Intercom.ContentImportSource.SyncBehavior,
            status: Intercom.ContentImportSource.Status,
            url: String,
            createdAt: Int64,
            updatedAt: Int64,
            audienceIds: [Int64]? = nil
        ) {
            self.id = id
            self.lastSyncedAt = lastSyncedAt
            self.syncBehavior = syncBehavior
            self.status = status
            self.url = url
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.audienceIds = audienceIds
            self.type = .contentImportSource
        }

        private init(
            type: Intercom.ContentImportSource.TypeValue,
            id: Int64,
            lastSyncedAt: Int64,
            syncBehavior: Intercom.ContentImportSource.SyncBehavior,
            status: Intercom.ContentImportSource.Status,
            url: String,
            createdAt: Int64,
            updatedAt: Int64,
            audienceIds: [Int64]?
        ) {
            self.type = type
            self.id = id
            self.lastSyncedAt = lastSyncedAt
            self.syncBehavior = syncBehavior
            self.status = status
            self.url = url
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.audienceIds = audienceIds
        }
    }
}

extension Intercom.ContentImportSource.TypeValue {
    public var description: String { rawValue }
}

extension Intercom.ContentImportSource.SyncBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "automatic": .automatic
            case "manual": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .automatic: "automatic"
        case .manual: "manual"
        case .other(let value): value
        }
    }
}

extension Intercom.ContentImportSource.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "deactivated": .deactivated
            case "deletion_in_progress": .deletionInProgress
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .deactivated: "deactivated"
        case .deletionInProgress: "deletion_in_progress"
        case .other(let value): value
        }
    }
}

extension Intercom.ContentImportSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case contentImportSource = "content_import_source"
    }
}

extension Intercom.ContentImportSource {
    public enum SyncBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case automatic
        case manual
        case other(String)
    }
}

extension Intercom.ContentImportSource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case deactivated
        case deletionInProgress
        case other(String)
    }
}
