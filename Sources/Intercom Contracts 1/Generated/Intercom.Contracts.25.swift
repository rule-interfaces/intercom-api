public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts1.Export.ReportingData {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Enqueue: Enqueue.Interface, Sendable {
        public protocol Interface {
            func create(_ request: IntercomContracts1.Export.ReportingData.Enqueue.Request.Create) async throws(Intercom.Failure) -> IntercomContracts1.Export.ReportingData.Enqueue.Reply.Create
        }
    }
}

extension IntercomContracts1.Export.ReportingData.Enqueue: HTTP.Interface {}

extension IntercomContracts1.Export.ReportingData.Enqueue.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "export/reporting_data/enqueue"
        HTTP.Body.json(IntercomContracts1.Export.ReportingData.Enqueue.Request.Create.self)
    }
}

extension IntercomContracts1.Export.ReportingData.Enqueue {
    public enum Request {}
}

extension IntercomContracts1.Export.ReportingData.Enqueue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var datasetId: String
        public var attributeIds: [String]
        public var startTime: Int64
        public var endTime: Int64

        public init(datasetId: String, attributeIds: [String], startTime: Int64, endTime: Int64) {
            self.datasetId = datasetId
            self.attributeIds = attributeIds
            self.startTime = startTime
            self.endTime = endTime
        }
    }
}

extension IntercomContracts1.Export.ReportingData.Enqueue {
    public enum Reply {}
}

extension IntercomContracts1.Export.ReportingData.Enqueue.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var jobIdentifier: String?
        public var status: String?
        public var downloadUrl: String?
        public var downloadExpiresAt: String?

        public init(jobIdentifier: String? = nil, status: String? = nil, downloadUrl: String? = nil, downloadExpiresAt: String? = nil) {
            self.jobIdentifier = jobIdentifier
            self.status = status
            self.downloadUrl = downloadUrl
            self.downloadExpiresAt = downloadExpiresAt
        }
    }
}
