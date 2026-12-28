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
    public struct GetDatasets: GetDatasets.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Intercom.Failure) -> IntercomContracts1.Export.ReportingData.GetDatasets.Reply.Get
        }
    }
}

extension IntercomContracts1.Export.ReportingData.GetDatasets: HTTP.Interface {}

extension IntercomContracts1.Export.ReportingData.GetDatasets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "export/reporting_data/get_datasets"
    }
}

extension IntercomContracts1.Export.ReportingData.GetDatasets {
    public enum Reply {}
}

extension IntercomContracts1.Export.ReportingData.GetDatasets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var data: [IntercomContracts1.Export.ReportingData.GetDatasets.Reply.Get.Data]?

        public init(type: String? = nil, data: [IntercomContracts1.Export.ReportingData.GetDatasets.Reply.Get.Data]? = nil) {
            self.type = type
            self.data = data
        }
    }
}

extension IntercomContracts1.Export.ReportingData.GetDatasets.Reply.Get.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attributes: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var qualifiedId: String?
        public var name: String?

        public init(id: String? = nil, qualifiedId: String? = nil, name: String? = nil) {
            self.id = id
            self.qualifiedId = qualifiedId
            self.name = name
        }
    }
}

extension IntercomContracts1.Export.ReportingData.GetDatasets.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var description: String?
        public var defaultTimeAttributeId: String?
        public var attributes: [IntercomContracts1.Export.ReportingData.GetDatasets.Reply.Get.Data.Attributes]?

        public init(
            id: String? = nil,
            name: String? = nil,
            description: String? = nil,
            defaultTimeAttributeId: String? = nil,
            attributes: [IntercomContracts1.Export.ReportingData.GetDatasets.Reply.Get.Data.Attributes]? = nil
        ) {
            self.id = id
            self.name = name
            self.description = description
            self.defaultTimeAttributeId = defaultTimeAttributeId
            self.attributes = attributes
        }
    }
}
