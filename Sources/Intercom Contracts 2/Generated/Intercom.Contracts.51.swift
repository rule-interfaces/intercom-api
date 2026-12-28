public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            func get(_ query: IntercomContracts2.Tags.Request.GetQuery) async throws(Intercom.Failure) -> IntercomContracts2.Tags.Reply.GetQuery
            func create(_ request: IntercomContracts2.Tags.Request.CreateBody) async throws(Intercom.Failure) -> Intercom.TagCreateResponse
            func get(tagId: String) async throws(Intercom.Failure) -> Intercom.Tag
            func update(tagId: String, _ request: IntercomContracts2.Tags.Request.Update) async throws(Intercom.Failure) -> Intercom.Tag
            func delete(tagId: String) async throws(Intercom.Failure)
        }
    }
}

extension IntercomContracts2.Tags: HTTP.Interface {}

extension IntercomContracts2.Tags.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "tags"
        HTTP.Query.form(IntercomContracts2.Tags.Request.GetQuery.self)
    }
}

extension IntercomContracts2.Tags.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "tags"
        HTTP.Body.json(IntercomContracts2.Tags.Request.CreateBody.self)
    }
}

extension IntercomContracts2.Tags.GetTagId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "tags"
        \.tagId
    }
}

extension IntercomContracts2.Tags.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "tags"
        \.tagId
        HTTP.Body.json(IntercomContracts2.Tags.Request.Update.self)
    }
}

extension IntercomContracts2.Tags.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "tags"
        \.tagId
    }
}

extension IntercomContracts2.Tags {
    public enum Request {}
}

extension IntercomContracts2.Tags.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var taggableType: IntercomContracts2.Tags.Request.GetQuery.TaggableType?
        public var taggableId: String?
        public var userId: String?
        public var email: String?
        public var companyId: String?
        public var name: String?

        public init(
            id: String? = nil,
            taggableType: IntercomContracts2.Tags.Request.GetQuery.TaggableType? = nil,
            taggableId: String? = nil,
            userId: String? = nil,
            email: String? = nil,
            companyId: String? = nil,
            name: String? = nil
        ) {
            self.id = id
            self.taggableType = taggableType
            self.taggableId = taggableId
            self.userId = userId
            self.email = email
            self.companyId = companyId
            self.name = name
        }
    }
}

extension IntercomContracts2.Tags.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case createOrUpdateTagRequest(Intercom.CreateOrUpdateTagRequest)
        indirect case untagCompanyRequest(Intercom.UntagCompanyRequest)
        indirect case tagCompanyRequest(Intercom.TagCompanyRequest)
        indirect case tagMultipleUsersRequest(Intercom.TagMultipleUsersRequest)
        case other(JSON)
    }
}

extension IntercomContracts2.Tags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var archived: Bool

        public init(archived: Bool) {
            self.archived = archived
        }
    }
}

extension IntercomContracts2.Tags {
    public enum Reply {}
}

extension IntercomContracts2.Tags.Reply {
    public enum GetQuery: Hashable, Sendable, JSON.Coded {
        indirect case tagList(Intercom.TagList)
        indirect case tagBasic(Intercom.TagBasic)
        case other(JSON)
    }
}

extension IntercomContracts2.Tags.Request.GetQuery.TaggableType {
    public var description: String { rawValue }
}

extension IntercomContracts2.Tags.Request.GetQuery {
    public enum TaggableType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case user
        case company
    }
}

extension IntercomContracts2.Tags.Reply.GetQuery {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Intercom.has(json, ["data"]) { return .tagList(try Intercom.TagList.coder.parse(json: json)) }
                if json.isObject && Intercom.has(json, ["id"]) { return .tagBasic(try Intercom.TagBasic.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .tagList(let value): try Intercom.TagList.coder.json(value)
                case .tagBasic(let value): try Intercom.TagBasic.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension IntercomContracts2.Tags.Request.CreateBody {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Intercom.has(json, ["name", "companies"]) {
                    do throws(JSON.Error) {
                        return .untagCompanyRequest(try Intercom.UntagCompanyRequest.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Intercom.has(json, ["name", "companies"]) { return .tagCompanyRequest(try Intercom.TagCompanyRequest.coder.parse(json: json)) }
                if json.isObject && Intercom.has(json, ["name", "users"]) { return .tagMultipleUsersRequest(try Intercom.TagMultipleUsersRequest.coder.parse(json: json)) }
                if json.isObject && Intercom.has(json, ["name"]) { return .createOrUpdateTagRequest(try Intercom.CreateOrUpdateTagRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createOrUpdateTagRequest(let value): try Intercom.CreateOrUpdateTagRequest.coder.json(value)
                case .untagCompanyRequest(let value): try Intercom.UntagCompanyRequest.coder.json(value)
                case .tagCompanyRequest(let value): try Intercom.TagCompanyRequest.coder.json(value)
                case .tagMultipleUsersRequest(let value): try Intercom.TagMultipleUsersRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
