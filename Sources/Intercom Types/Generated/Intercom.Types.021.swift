public import Coder
public import IETF_RFC_3339
public import Intercom_Types_1
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowExport: Hashable, Sendable, JSON.Coded {
        public var exportVersion: String?
        public var exportedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var appId: Int64?
        public var workflow: Intercom.WorkflowExport.Workflow?

        public init(exportVersion: String? = nil, exportedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, appId: Int64? = nil, workflow: Intercom.WorkflowExport.Workflow? = nil) {
            self.exportVersion = exportVersion
            self.exportedAt = exportedAt
            self.appId = appId
            self.workflow = workflow
        }
    }
}

extension Intercom.WorkflowExport.Workflow.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "live": .live
            case "draft": .draft
            case "paused": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .live: "live"
        case .draft: "draft"
        case .paused: "paused"
        case .other(let value): value
        }
    }
}

extension Intercom.WorkflowExport.Workflow {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case live
        case draft
        case paused
        case other(String)
    }
}

extension Intercom.WorkflowExport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Workflow: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var title: String?
        public var description: String?
        public var triggerType: String?
        public var state: Intercom.WorkflowExport.Workflow.State?
        public var targetChannels: [String]?
        public var preferredDevices: [String]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var targeting: JSON?
        public var snapshot: JSON?
        public var attributes: [JSON]?
        public var embeddedRules: [JSON]?

        public init(
            id: String? = nil,
            title: String? = nil,
            description: String? = nil,
            triggerType: String? = nil,
            state: Intercom.WorkflowExport.Workflow.State? = nil,
            targetChannels: [String]? = nil,
            preferredDevices: [String]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            targeting: JSON? = nil,
            snapshot: JSON? = nil,
            attributes: [JSON]? = nil,
            embeddedRules: [JSON]? = nil
        ) {
            self.id = id
            self.title = title
            self.description = description
            self.triggerType = triggerType
            self.state = state
            self.targetChannels = targetChannels
            self.preferredDevices = preferredDevices
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.targeting = targeting
            self.snapshot = snapshot
            self.attributes = attributes
            self.embeddedRules = embeddedRules
        }
    }
}
