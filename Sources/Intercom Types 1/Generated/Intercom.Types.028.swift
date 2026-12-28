public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompaniesBulkJob: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var state: Intercom.CompaniesBulkJob.State?
        public var createdAt: Int64?
        public var updatedAt: Int64?
        public var completedAt: Int64?
        public var tasks: [Intercom.CompaniesBulkJob.Tasks]?
        public var url: String?

        public init(
            id: String? = nil,
            type: String? = nil,
            state: Intercom.CompaniesBulkJob.State? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil,
            completedAt: Int64? = nil,
            tasks: [Intercom.CompaniesBulkJob.Tasks]? = nil,
            url: String? = nil
        ) {
            self.id = id
            self.type = type
            self.state = state
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.completedAt = completedAt
            self.tasks = tasks
            self.url = url
        }
    }
}

extension Intercom.CompaniesBulkJob.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "running": .running
            case "completed": .completed
            case "completed_with_errors": .completedWithErrors
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .running: "running"
        case .completed: "completed"
        case .completedWithErrors: "completed_with_errors"
        case .other(let value): value
        }
    }
}

extension Intercom.CompaniesBulkJob.Tasks.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "running": .running
            case "completed": .completed
            case "completed_with_errors": .completedWithErrors
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .running: "running"
        case .completed: "completed"
        case .completedWithErrors: "completed_with_errors"
        case .other(let value): value
        }
    }
}

extension Intercom.CompaniesBulkJob.Tasks {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case running
        case completed
        case completedWithErrors
        case other(String)
    }
}

extension Intercom.CompaniesBulkJob {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case running
        case completed
        case completedWithErrors
        case other(String)
    }
}

extension Intercom.CompaniesBulkJob {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tasks: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var itemCount: Int64?
        public var state: Intercom.CompaniesBulkJob.Tasks.State?
        public var createdAt: Int64?
        public var startedAt: Int64?
        public var completedAt: Int64?

        public init(id: String? = nil, itemCount: Int64? = nil, state: Intercom.CompaniesBulkJob.Tasks.State? = nil, createdAt: Int64? = nil, startedAt: Int64? = nil, completedAt: Int64? = nil) {
            self.id = id
            self.itemCount = itemCount
            self.state = state
            self.createdAt = createdAt
            self.startedAt = startedAt
            self.completedAt = completedAt
        }
    }
}
