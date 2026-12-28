public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts1.Companies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            var delete: IntercomContracts1.Companies.Bulk.Delete { get }
            func create(_ request: IntercomContracts1.Companies.Bulk.Request.Create) async throws(Intercom.Failure) -> Intercom.CompaniesBulkJob
            func update(_ request: IntercomContracts1.Companies.Bulk.Request.Update) async throws(Intercom.Failure) -> Intercom.CompaniesBulkJob
            func get(id: String) async throws(Intercom.Failure) -> Intercom.CompaniesBulkJob
        }
    }
}

extension IntercomContracts1.Companies.Bulk: HTTP.Interface {}

extension IntercomContracts1.Companies.Bulk.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "companies/bulk"
        HTTP.Body.json(IntercomContracts1.Companies.Bulk.Request.Create.self)
    }
}

extension IntercomContracts1.Companies.Bulk.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "companies/bulk"
        HTTP.Body.json(IntercomContracts1.Companies.Bulk.Request.Update.self)
    }
}

extension IntercomContracts1.Companies.Bulk.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "companies/bulk"
        \.id
    }
}

extension IntercomContracts1.Companies.Bulk {
    public enum Request {}
}

extension IntercomContracts1.Companies.Bulk.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var companies: [IntercomContracts1.Companies.Bulk.Request.Create.Companies]
        public var job: IntercomContracts1.Companies.Bulk.Request.Create.Job?

        public init(companies: [IntercomContracts1.Companies.Bulk.Request.Create.Companies], job: IntercomContracts1.Companies.Bulk.Request.Create.Job? = nil) {
            self.companies = companies
            self.job = job
        }
    }
}

extension IntercomContracts1.Companies.Bulk.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var companies: [IntercomContracts1.Companies.Bulk.Request.Update.Companies]
        public var job: IntercomContracts1.Companies.Bulk.Request.Update.Job?

        public init(companies: [IntercomContracts1.Companies.Bulk.Request.Update.Companies], job: IntercomContracts1.Companies.Bulk.Request.Update.Job? = nil) {
            self.companies = companies
            self.job = job
        }
    }
}

extension IntercomContracts1.Companies.Bulk.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Companies: Hashable, Sendable, JSON.Coded {
        public var companyId: String?
        public var name: String?
        public var plan: String?
        public var size: Int64?
        public var website: String?
        public var industry: String?
        public var customAttributes: JSON?
        public var remoteCreatedAt: Int64?
        public var monthlySpend: Int64?
        public var updateLastRequestAt: Bool?

        public init(
            companyId: String? = nil,
            name: String? = nil,
            plan: String? = nil,
            size: Int64? = nil,
            website: String? = nil,
            industry: String? = nil,
            customAttributes: JSON? = nil,
            remoteCreatedAt: Int64? = nil,
            monthlySpend: Int64? = nil,
            updateLastRequestAt: Bool? = nil
        ) {
            self.companyId = companyId
            self.name = name
            self.plan = plan
            self.size = size
            self.website = website
            self.industry = industry
            self.customAttributes = customAttributes
            self.remoteCreatedAt = remoteCreatedAt
            self.monthlySpend = monthlySpend
            self.updateLastRequestAt = updateLastRequestAt
        }
    }
}

extension IntercomContracts1.Companies.Bulk.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Job: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension IntercomContracts1.Companies.Bulk.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Companies: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String?
        public var plan: String?
        public var size: Int64?
        public var website: String?
        public var industry: String?
        public var customAttributes: JSON?
        public var remoteCreatedAt: Int64?
        public var monthlySpend: Int64?
        public var updateLastRequestAt: Bool?

        public init(
            id: String,
            name: String? = nil,
            plan: String? = nil,
            size: Int64? = nil,
            website: String? = nil,
            industry: String? = nil,
            customAttributes: JSON? = nil,
            remoteCreatedAt: Int64? = nil,
            monthlySpend: Int64? = nil,
            updateLastRequestAt: Bool? = nil
        ) {
            self.id = id
            self.name = name
            self.plan = plan
            self.size = size
            self.website = website
            self.industry = industry
            self.customAttributes = customAttributes
            self.remoteCreatedAt = remoteCreatedAt
            self.monthlySpend = monthlySpend
            self.updateLastRequestAt = updateLastRequestAt
        }
    }
}

extension IntercomContracts1.Companies.Bulk.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Job: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}
