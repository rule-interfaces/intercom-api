public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts1.Companies.Bulk {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Delete: Delete.Interface, Sendable {
        public protocol Interface {
            func create(_ request: IntercomContracts1.Companies.Bulk.Delete.Request.Create) async throws(Intercom.Failure) -> Intercom.CompaniesBulkJob
        }
    }
}

extension IntercomContracts1.Companies.Bulk.Delete: HTTP.Interface {}

extension IntercomContracts1.Companies.Bulk.Delete.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "companies/bulk/delete"
        HTTP.Body.json(IntercomContracts1.Companies.Bulk.Delete.Request.Create.self)
    }
}

extension IntercomContracts1.Companies.Bulk.Delete {
    public enum Request {}
}

extension IntercomContracts1.Companies.Bulk.Delete.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var companies: [IntercomContracts1.Companies.Bulk.Delete.Request.Create.Companies]
        public var job: IntercomContracts1.Companies.Bulk.Delete.Request.Create.Job?

        public init(companies: [IntercomContracts1.Companies.Bulk.Delete.Request.Create.Companies], job: IntercomContracts1.Companies.Bulk.Delete.Request.Create.Job? = nil) {
            self.companies = companies
            self.job = job
        }
    }
}

extension IntercomContracts1.Companies.Bulk.Delete.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Companies: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension IntercomContracts1.Companies.Bulk.Delete.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Job: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}
