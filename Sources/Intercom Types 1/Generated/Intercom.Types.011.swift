public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataExport: Hashable, Sendable, JSON.Coded {
        public var jobIdentifier: String?
        public var status: Intercom.DataExport.Status?
        public var downloadExpiresAt: String?
        public var downloadUrl: String?

        public init(jobIdentifier: String? = nil, status: Intercom.DataExport.Status? = nil, downloadExpiresAt: String? = nil, downloadUrl: String? = nil) {
            self.jobIdentifier = jobIdentifier
            self.status = status
            self.downloadExpiresAt = downloadExpiresAt
            self.downloadUrl = downloadUrl
        }
    }
}

extension Intercom.DataExport.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "in_progress": .inProgress
            case "failed": .failed
            case "completed": .completed
            case "no_data": .noData
            case "canceled": .canceled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .inProgress: "in_progress"
        case .failed: "failed"
        case .completed: "completed"
        case .noData: "no_data"
        case .canceled: "canceled"
        case .other(let value): value
        }
    }
}

extension Intercom.DataExport {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case inProgress
        case failed
        case completed
        case noData
        case canceled
        case other(String)
    }
}
