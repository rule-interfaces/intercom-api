public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts1.Export {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ReportingData: ReportingData.Interface, Sendable {
        public protocol Interface {
            var enqueue: IntercomContracts1.Export.ReportingData.Enqueue { get }
            var getDatasets: IntercomContracts1.Export.ReportingData.GetDatasets { get }
            func get(jobIdentifier: String) async throws(Intercom.Failure) -> IntercomContracts1.Export.ReportingData.Reply.Get
        }
    }
}

extension IntercomContracts1.Export.ReportingData: HTTP.Interface {}

extension IntercomContracts1.Export.ReportingData.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("export/reporting_data/get_datasets")
        "export/reporting_data"
        \.jobIdentifier
    }
}

extension IntercomContracts1.Export.ReportingData {
    public enum Reply {}
}

extension IntercomContracts1.Export.ReportingData.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var jobIdentifier: String?
        public var status: IntercomContracts1.Export.ReportingData.Reply.Get.Status?
        public var downloadUrl: String?
        public var downloadExpiresAt: IntercomContracts1.Export.ReportingData.Reply.Get.DownloadExpiresAt?

        public init(
            jobIdentifier: String? = nil,
            status: IntercomContracts1.Export.ReportingData.Reply.Get.Status? = nil,
            downloadUrl: String? = nil,
            downloadExpiresAt: IntercomContracts1.Export.ReportingData.Reply.Get.DownloadExpiresAt? = nil
        ) {
            self.jobIdentifier = jobIdentifier
            self.status = status
            self.downloadUrl = downloadUrl
            self.downloadExpiresAt = downloadExpiresAt
        }
    }
}

extension IntercomContracts1.Export.ReportingData.Reply.Get.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "complete": .complete
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .complete: "complete"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension IntercomContracts1.Export.ReportingData.Reply.Get.DownloadExpiresAt {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension IntercomContracts1.Export.ReportingData.Reply.Get {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case complete
        case failed
        case other(String)
    }
}

extension IntercomContracts1.Export.ReportingData.Reply.Get {
    public enum DownloadExpiresAt: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}
