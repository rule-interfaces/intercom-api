public import Coder
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension IntercomContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Conversations: Conversations.Interface, Sendable {
        public protocol Interface {
            var tags: IntercomContracts2.Conversations.Tags { get }
            var search: IntercomContracts2.Conversations.Search { get }
            var customers: IntercomContracts2.Conversations.Customers { get }
            var redact: IntercomContracts2.Conversations.Redact { get }
            var deleted: IntercomContracts2.Conversations.Deleted { get }
            var stream: IntercomContracts2.Conversations.Stream { get }
            var attributes: IntercomContracts2.Conversations.Attributes { get }
            var handlingEvents: IntercomContracts2.Conversations.HandlingEvents { get }
            var teamHandlingSegments: IntercomContracts2.Conversations.TeamHandlingSegments { get }
            var hitlEvents: IntercomContracts2.Conversations.HitlEvents { get }
            var sideConversations: IntercomContracts2.Conversations.SideConversations { get }
            func list(_ query: IntercomContracts2.Conversations.Request.ListQuery) async throws(Intercom.Failure) -> Intercom.ConversationList
            func create(_ request: IntercomContracts2.Conversations.Request.Create) async throws(Intercom.Failure) -> IntercomContracts2.Conversations.ReplyValues.Create
            func get(conversationId: String, _ query: IntercomContracts2.Conversations.Request.GetQuery) async throws(Intercom.Failure) -> Intercom.Conversation
            func update(
                conversationId: String,
                _ query: IntercomContracts2.Conversations.Request.UpdateQuery,
                _ request: IntercomContracts2.Conversations.Request.Update
            ) async throws(Intercom.Failure) -> Intercom.Conversation
            func delete(conversationId: String, _ query: IntercomContracts2.Conversations.Request.DeleteQuery) async throws(Intercom.Failure) -> Intercom.ConversationDeleted
            func reply(conversationId: String, _ request: Intercom.ReplyConversationRequest) async throws(Intercom.Failure) -> Intercom.Conversation
            func manage(conversationId: String, _ request: IntercomContracts2.Conversations.Request.ManageBody) async throws(Intercom.Failure) -> Intercom.Conversation
            func rating(conversationId: String, _ request: IntercomContracts2.Conversations.Request.Rating) async throws(Intercom.Failure) -> Intercom.RatedConversation
            func convert(conversationId: String, _ request: IntercomContracts2.Conversations.Request.Convert) async throws(Intercom.Failure) -> Intercom.Ticket?
            func merge(conversationId: String, _ request: IntercomContracts2.Conversations.Request.Merge) async throws(Intercom.Failure) -> Intercom.Conversation
        }
    }
}

extension IntercomContracts2.Conversations: HTTP.Interface {}

extension IntercomContracts2.Conversations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "conversations"
        HTTP.Query.form(IntercomContracts2.Conversations.Request.ListQuery.self)
    }
}

extension IntercomContracts2.Conversations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "conversations"
        HTTP.Body.json(IntercomContracts2.Conversations.Request.Create.self)
    }
}

extension IntercomContracts2.Conversations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("conversations/attributes", "conversations/deleted")
        "conversations"
        \.conversationId
        HTTP.Query.form(IntercomContracts2.Conversations.Request.GetQuery.self).minimum(1, "include_part_types") { $0.includePartTypes?.elements.count }.minimum(1, "exclude_part_types") {
            $0.excludePartTypes?.elements.count
        }
    }
}

extension IntercomContracts2.Conversations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "conversations"
        \.conversationId
        HTTP.Query.form(IntercomContracts2.Conversations.Request.UpdateQuery.self)
        HTTP.Body.json(IntercomContracts2.Conversations.Request.Update.self)
    }
}

extension IntercomContracts2.Conversations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "conversations"
        \.conversationId
        HTTP.Query.form(IntercomContracts2.Conversations.Request.DeleteQuery.self)
    }
}

extension IntercomContracts2.Conversations.Reply: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "conversations"
        \.conversationId
        "reply"
        HTTP.Body.json(Intercom.ReplyConversationRequest.self)
    }
}

extension IntercomContracts2.Conversations.Manage: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "conversations"
        \.conversationId
        "parts"
        HTTP.Body.json(IntercomContracts2.Conversations.Request.ManageBody.self)
    }
}

extension IntercomContracts2.Conversations.Rating: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "conversations"
        \.conversationId
        "rating"
        HTTP.Body.json(IntercomContracts2.Conversations.Request.Rating.self)
    }
}

extension IntercomContracts2.Conversations.Convert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "conversations"
        \.conversationId
        "convert"
        HTTP.Body.json(IntercomContracts2.Conversations.Request.Convert.self)
    }
}

extension IntercomContracts2.Conversations.Merge: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "conversations"
        \.conversationId
        "merge"
        HTTP.Body.json(IntercomContracts2.Conversations.Request.Merge.self)
    }
}

extension IntercomContracts2.Conversations {
    public enum Request {}
}

extension IntercomContracts2.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var startingAfter: String?
        public var includeMonitors: Bool?
        public var includeScorecards: Bool?

        public init(perPage: Int64? = nil, startingAfter: String? = nil, includeMonitors: Bool? = nil, includeScorecards: Bool? = nil) {
            self.perPage = perPage
            self.startingAfter = startingAfter
            self.includeMonitors = includeMonitors
            self.includeScorecards = includeScorecards
        }
    }
}

extension IntercomContracts2.Conversations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var from: IntercomContracts2.Conversations.Request.Create.From
        public var body: String
        public var subject: String?
        public var attachmentUrls: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?
        public var createdAt: Int64?
        public var messageType: String?
        public var brandId: String?

        public init(
            from: IntercomContracts2.Conversations.Request.Create.From,
            body: String,
            subject: String? = nil,
            attachmentUrls: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
            createdAt: Int64? = nil,
            messageType: String? = nil,
            brandId: String? = nil
        ) {
            self.from = from
            self.body = body
            self.subject = subject
            self.attachmentUrls = attachmentUrls
            self.createdAt = createdAt
            self.messageType = messageType
            self.brandId = brandId
        }
    }
}

extension IntercomContracts2.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var displayAs: String?
        public var includeTranslations: Bool?
        public var includeEmailHistory: Bool?
        public var partsCreatedAfter: Int64?
        public var partsCreatedBefore: Int64?
        public var includeMonitors: Bool?
        public var includeScorecards: Bool?
        public var includePartTypes: Intercom.Joined<String>?
        public var excludePartTypes: Intercom.Joined<String>?
        public var page: Int64?
        public var perPage: Int64?

        public init(
            displayAs: String? = nil,
            includeTranslations: Bool? = nil,
            includeEmailHistory: Bool? = nil,
            partsCreatedAfter: Int64? = nil,
            partsCreatedBefore: Int64? = nil,
            includeMonitors: Bool? = nil,
            includeScorecards: Bool? = nil,
            includePartTypes: Intercom.Joined<String>? = nil,
            excludePartTypes: Intercom.Joined<String>? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil
        ) {
            self.displayAs = displayAs
            self.includeTranslations = includeTranslations
            self.includeEmailHistory = includeEmailHistory
            self.partsCreatedAfter = partsCreatedAfter
            self.partsCreatedBefore = partsCreatedBefore
            self.includeMonitors = includeMonitors
            self.includeScorecards = includeScorecards
            self.includePartTypes = includePartTypes
            self.excludePartTypes = excludePartTypes
            self.page = page
            self.perPage = perPage
        }
    }
}

extension IntercomContracts2.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var displayAs: String?

        public init(displayAs: String? = nil) {
            self.displayAs = displayAs
        }
    }
}

extension IntercomContracts2.Conversations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var read: Bool?
        public var title: String?
        public var customAttributes: [String: IntercomContracts2.Conversations.Request.Update.CustomAttributes]?
        public var companyId: String?

        public init(read: Bool? = nil, title: String? = nil, customAttributes: [String: IntercomContracts2.Conversations.Request.Update.CustomAttributes]? = nil, companyId: String? = nil) {
            self.read = read
            self.title = title
            self.customAttributes = customAttributes
            self.companyId = companyId
        }
    }
}

extension IntercomContracts2.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var retainMetrics: Bool?

        public init(retainMetrics: Bool? = nil) {
            self.retainMetrics = retainMetrics
        }
    }
}

extension IntercomContracts2.Conversations.Request {
    public enum ManageBody: Hashable, Sendable, JSON.Coded {
        indirect case closeConversationRequest(Intercom.CloseConversationRequest)
        indirect case snoozeConversationRequest(Intercom.SnoozeConversationRequest)
        indirect case openConversationRequest(Intercom.OpenConversationRequest)
        indirect case assignConversationRequest(Intercom.AssignConversationRequest)
        case other(JSON)
    }
}

extension IntercomContracts2.Conversations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rating: Hashable, Sendable, JSON.Coded {
        public var intercomUserId: String
        public var rating: Int64
        public var remark: String?

        public init(intercomUserId: String, rating: Int64, remark: String? = nil) {
            self.intercomUserId = intercomUserId
            self.rating = rating
            self.remark = remark
        }
    }
}

extension IntercomContracts2.Conversations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Convert: Hashable, Sendable, JSON.Coded {
        public var ticketTypeId: String
        public var ticketStateId: String?
        public var attributes: [String: IntercomContracts2.Conversations.Request.Convert.Attributes]?

        public init(ticketTypeId: String, ticketStateId: String? = nil, attributes: [String: IntercomContracts2.Conversations.Request.Convert.Attributes]? = nil) {
            self.ticketTypeId = ticketTypeId
            self.ticketStateId = ticketStateId
            self.attributes = attributes
        }
    }
}

extension IntercomContracts2.Conversations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Merge: Hashable, Sendable, JSON.Coded {
        public var mergeIntoConversationId: Int64

        public init(mergeIntoConversationId: Int64) {
            self.mergeIntoConversationId = mergeIntoConversationId
        }
    }
}

extension IntercomContracts2.Conversations {
    public enum ReplyValues {}
}

extension IntercomContracts2.Conversations.ReplyValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var createdAt: Int64
        public var body: String
        public var messageType: IntercomContracts2.Conversations.ReplyValues.Create.MessageType
        public var conversationId: String
        public var subject: String?
        public var owner: Intercom.Admin?
        public var template: String?
        public var externalId: String?
        public var whatsappMessageId: String?

        public init(
            type: String,
            id: String,
            createdAt: Int64,
            body: String,
            messageType: IntercomContracts2.Conversations.ReplyValues.Create.MessageType,
            conversationId: String,
            subject: String? = nil,
            owner: Intercom.Admin? = nil,
            template: String? = nil,
            externalId: String? = nil,
            whatsappMessageId: String? = nil
        ) {
            self.type = type
            self.id = id
            self.createdAt = createdAt
            self.body = body
            self.messageType = messageType
            self.conversationId = conversationId
            self.subject = subject
            self.owner = owner
            self.template = template
            self.externalId = externalId
            self.whatsappMessageId = whatsappMessageId
        }
    }
}

extension IntercomContracts2.Conversations.Request.Create.From.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "lead": .lead
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lead: "lead"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension IntercomContracts2.Conversations.Request.Create.From {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lead
        case user
        case other(String)
    }
}

extension IntercomContracts2.Conversations.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct From: Hashable, Sendable, JSON.Coded {
        public var type: IntercomContracts2.Conversations.Request.Create.From.TypeValue
        public var id: String?
        public var userId: String?
        public var email: String?

        public init(type: IntercomContracts2.Conversations.Request.Create.From.TypeValue, id: String? = nil, userId: String? = nil, email: String? = nil) {
            self.type = type
            self.id = id
            self.userId = userId
            self.email = email
        }
    }
}

extension IntercomContracts2.Conversations.ReplyValues.Create.MessageType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "email": .email
            case "inapp": .inapp
            case "facebook": .facebook
            case "twitter": .twitter
            case "whatsapp": .whatsapp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "email"
        case .inapp: "inapp"
        case .facebook: "facebook"
        case .twitter: "twitter"
        case .whatsapp: "whatsapp"
        case .other(let value): value
        }
    }
}

extension IntercomContracts2.Conversations.ReplyValues.Create {
    public enum MessageType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case inapp
        case facebook
        case twitter
        case whatsapp
        case other(String)
    }
}

extension IntercomContracts2.Conversations.Request.Update.CustomAttributes {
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
                if json.isString || json.isNumber { return .datetime(try Intercom.Datetime.coder.parse(json: json)) }
                if json.isObject { return .customObjectInstanceList(try Intercom.CustomObjectInstanceList.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .datetime(let value): try Intercom.Datetime.coder.json(value)
                case .customObjectInstanceList(let value): try Intercom.CustomObjectInstanceList.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension IntercomContracts2.Conversations.Request.Update {
    public enum CustomAttributes: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case datetime(Intercom.Datetime)
        indirect case customObjectInstanceList(Intercom.CustomObjectInstanceList)
        case other(JSON)
    }
}

extension IntercomContracts2.Conversations.Request.ManageBody {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["message_type"] == .string("close") && json["type"] == .string("admin") {
                    return .closeConversationRequest(try Intercom.CloseConversationRequest.coder.parse(json: json))
                }
                if json.isObject && json["message_type"] == .string("assignment") { return .assignConversationRequest(try Intercom.AssignConversationRequest.coder.parse(json: json)) }
                if json.isObject && json["message_type"] == .string("snoozed") { return .snoozeConversationRequest(try Intercom.SnoozeConversationRequest.coder.parse(json: json)) }
                if json.isObject && json["message_type"] == .string("open") { return .openConversationRequest(try Intercom.OpenConversationRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .closeConversationRequest(let value): try Intercom.CloseConversationRequest.coder.json(value)
                case .snoozeConversationRequest(let value): try Intercom.SnoozeConversationRequest.coder.json(value)
                case .openConversationRequest(let value): try Intercom.OpenConversationRequest.coder.json(value)
                case .assignConversationRequest(let value): try Intercom.AssignConversationRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension IntercomContracts2.Conversations.Request.Convert.Attributes {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .integerList(try JSON.Array(Int64.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .textList(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .integerList(let value): try JSON.Array(Int64.coder).json(value)
                case .textList(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension IntercomContracts2.Conversations.Request.Convert {
    public enum Attributes: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case integerList([Int64])
        indirect case textList([String])
        case other(JSON)
    }
}
