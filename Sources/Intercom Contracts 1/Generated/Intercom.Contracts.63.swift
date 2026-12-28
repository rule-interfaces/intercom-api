public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Companies: Companies.Interface, Sendable {
        public protocol Interface {
            var contacts: IntercomContracts1.Companies.Contacts { get }
            var segments: IntercomContracts1.Companies.Segments { get }
            var notes: IntercomContracts1.Companies.Notes { get }
            var search: IntercomContracts1.Companies.Search { get }
            var list: IntercomContracts1.Companies.List { get }
            var scroll: IntercomContracts1.Companies.Scroll { get }
            var bulk: IntercomContracts1.Companies.Bulk { get }
            func get(_ query: IntercomContracts1.Companies.Request.GetQuery) async throws(Intercom.Failure) -> IntercomContracts1.Companies.Reply.GetQuery
            func create(_ request: IntercomContracts1.Companies.Request.Create) async throws(Intercom.Failure) -> Intercom.Company
            func get(companyId: String, _ query: IntercomContracts1.Companies.Request.GetCompanyIdQuery) async throws(Intercom.Failure) -> IntercomContracts1.Companies.Reply.GetCompanyId
            func update(companyId: String, _ request: IntercomContracts1.Companies.Request.Update) async throws(Intercom.Failure) -> Intercom.Company
            func delete(companyId: String) async throws(Intercom.Failure) -> Intercom.DeletedCompanyObject
        }
    }
}

extension IntercomContracts1.Companies: HTTP.Interface {}

extension IntercomContracts1.Companies.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "companies"
        HTTP.Query.form(IntercomContracts1.Companies.Request.GetQuery.self)
    }
}

extension IntercomContracts1.Companies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "companies"
        HTTP.Body.json(IntercomContracts1.Companies.Request.Create.self)
    }
}

extension IntercomContracts1.Companies.GetCompanyId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("companies/scroll")
        "companies"
        \.companyId
        HTTP.Query.form(IntercomContracts1.Companies.Request.GetCompanyIdQuery.self)
    }
}

extension IntercomContracts1.Companies.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("companies/bulk")
        "companies"
        \.companyId
        HTTP.Body.json(IntercomContracts1.Companies.Request.Update.self)
    }
}

extension IntercomContracts1.Companies.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "companies"
        \.companyId
    }
}

extension IntercomContracts1.Companies {
    public enum Request {}
}

extension IntercomContracts1.Companies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var companyId: String?
        public var tagId: String?
        public var segmentId: String?
        public var type: IntercomContracts1.Companies.Request.GetQuery.TypeValue?
        public var page: Int64?
        public var perPage: Int64?

        public init(
            name: String? = nil,
            companyId: String? = nil,
            tagId: String? = nil,
            segmentId: String? = nil,
            type: IntercomContracts1.Companies.Request.GetQuery.TypeValue? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil
        ) {
            self.name = name
            self.companyId = companyId
            self.tagId = tagId
            self.segmentId = segmentId
            self.type = type
            self.page = page
            self.perPage = perPage
        }
    }
}

extension IntercomContracts1.Companies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var companyId: String?
        public var id: String?
        public var plan: String?
        public var size: Int64?
        public var website: String?
        public var industry: String?
        public var customAttributes: [String: IntercomContracts1.Companies.Request.Create.CustomAttributes]?
        public var remoteCreatedAt: Int64?
        public var updateLastRequestAt: Bool?
        public var monthlySpend: Int64?

        public init(
            name: String? = nil,
            companyId: String? = nil,
            id: String? = nil,
            plan: String? = nil,
            size: Int64? = nil,
            website: String? = nil,
            industry: String? = nil,
            customAttributes: [String: IntercomContracts1.Companies.Request.Create.CustomAttributes]? = nil,
            remoteCreatedAt: Int64? = nil,
            updateLastRequestAt: Bool? = nil,
            monthlySpend: Int64? = nil
        ) {
            self.name = name
            self.companyId = companyId
            self.id = id
            self.plan = plan
            self.size = size
            self.website = website
            self.industry = industry
            self.customAttributes = customAttributes
            self.remoteCreatedAt = remoteCreatedAt
            self.updateLastRequestAt = updateLastRequestAt
            self.monthlySpend = monthlySpend
        }
    }
}

extension IntercomContracts1.Companies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetCompanyIdQuery: Hashable, Sendable, Form.Coded {
        public var type: IntercomContracts1.Companies.Request.GetCompanyIdQuery.TypeValue?
        public var page: Int64?
        public var perPage: Int64?

        public init(type: IntercomContracts1.Companies.Request.GetCompanyIdQuery.TypeValue? = nil, page: Int64? = nil, perPage: Int64? = nil) {
            self.type = type
            self.page = page
            self.perPage = perPage
        }
    }
}

extension IntercomContracts1.Companies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var updateLastRequestAt: Bool?
        public var plan: String?
        public var size: Int64?
        public var website: String?
        public var industry: String?
        public var customAttributes: [String: IntercomContracts1.Companies.Request.Update.CustomAttributes]?
        public var remoteCreatedAt: Int64?
        public var monthlySpend: Int64?

        public init(
            name: String? = nil,
            updateLastRequestAt: Bool? = nil,
            plan: String? = nil,
            size: Int64? = nil,
            website: String? = nil,
            industry: String? = nil,
            customAttributes: [String: IntercomContracts1.Companies.Request.Update.CustomAttributes]? = nil,
            remoteCreatedAt: Int64? = nil,
            monthlySpend: Int64? = nil
        ) {
            self.name = name
            self.updateLastRequestAt = updateLastRequestAt
            self.plan = plan
            self.size = size
            self.website = website
            self.industry = industry
            self.customAttributes = customAttributes
            self.remoteCreatedAt = remoteCreatedAt
            self.monthlySpend = monthlySpend
        }
    }
}

extension IntercomContracts1.Companies {
    public enum Reply {}
}

extension IntercomContracts1.Companies.Reply {
    public enum GetQuery: Hashable, Sendable, JSON.Coded {
        indirect case company(Intercom.Company)
        indirect case companyList(Intercom.CompanyList)
        indirect case companyUserList(Intercom.CompanyUserList)
        case other(JSON)
    }
}

extension IntercomContracts1.Companies.Reply {
    public enum GetCompanyId: Hashable, Sendable, JSON.Coded {
        indirect case company(Intercom.Company)
        indirect case companyUserList(Intercom.CompanyUserList)
        case other(JSON)
    }
}

extension IntercomContracts1.Companies.Request.GetQuery.TypeValue {
    public var description: String { rawValue }
}

extension IntercomContracts1.Companies.Request.GetQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case user
        case users
    }
}

extension IntercomContracts1.Companies.Reply.GetQuery {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Intercom.has(json, ["id"]) { return .company(try Intercom.Company.coder.parse(json: json)) }
                if json.isObject && Intercom.has(json, ["data"]) { return .companyList(try Intercom.CompanyList.coder.parse(json: json)) }
                if json.isObject && Intercom.has(json, ["users"]) { return .companyUserList(try Intercom.CompanyUserList.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .company(let value): try Intercom.Company.coder.json(value)
                case .companyList(let value): try Intercom.CompanyList.coder.json(value)
                case .companyUserList(let value): try Intercom.CompanyUserList.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension IntercomContracts1.Companies.Request.Create.CustomAttributes {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension IntercomContracts1.Companies.Request.Create {
    public enum CustomAttributes: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension IntercomContracts1.Companies.Request.GetCompanyIdQuery.TypeValue {
    public var description: String { rawValue }
}

extension IntercomContracts1.Companies.Request.GetCompanyIdQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case user
        case users
    }
}

extension IntercomContracts1.Companies.Reply.GetCompanyId {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Intercom.has(json, ["id"]) { return .company(try Intercom.Company.coder.parse(json: json)) }
                if json.isObject && Intercom.has(json, ["users"]) { return .companyUserList(try Intercom.CompanyUserList.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .company(let value): try Intercom.Company.coder.json(value)
                case .companyUserList(let value): try Intercom.CompanyUserList.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension IntercomContracts1.Companies.Request.Update.CustomAttributes {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension IntercomContracts1.Companies.Request.Update {
    public enum CustomAttributes: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}
