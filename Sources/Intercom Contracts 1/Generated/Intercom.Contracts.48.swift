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

extension IntercomContracts1.HelpCenter {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Collections: Collections.Interface, Sendable {
        public protocol Interface {
            func list(_ query: IntercomContracts1.HelpCenter.Collections.Request.ListQuery) async throws(Intercom.Failure) -> Intercom.CollectionList
            func create(_ request: IntercomContracts1.HelpCenter.Collections.Request.Create) async throws(Intercom.Failure) -> Intercom.Collection
            func get(collectionId: Int64) async throws(Intercom.Failure) -> Intercom.Collection
            func update(collectionId: Int64, _ request: IntercomContracts1.HelpCenter.Collections.Request.Update) async throws(Intercom.Failure) -> Intercom.Collection
            func delete(collectionId: Int64) async throws(Intercom.Failure) -> Intercom.DeletedCollectionObject
        }
    }
}

extension IntercomContracts1.HelpCenter.Collections: HTTP.Interface {}

extension IntercomContracts1.HelpCenter.Collections.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "help_center/collections"
        HTTP.Query.form(IntercomContracts1.HelpCenter.Collections.Request.ListQuery.self)
    }
}

extension IntercomContracts1.HelpCenter.Collections.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "help_center/collections"
        HTTP.Body.json(IntercomContracts1.HelpCenter.Collections.Request.Create.self)
    }
}

extension IntercomContracts1.HelpCenter.Collections.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "help_center/collections"
        \.collectionId
    }
}

extension IntercomContracts1.HelpCenter.Collections.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "help_center/collections"
        \.collectionId
        HTTP.Body.json(IntercomContracts1.HelpCenter.Collections.Request.Update.self)
    }
}

extension IntercomContracts1.HelpCenter.Collections.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "help_center/collections"
        \.collectionId
    }
}

extension IntercomContracts1.HelpCenter.Collections {
    public enum Request {}
}

extension IntercomContracts1.HelpCenter.Collections.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var helpCenterId: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil, helpCenterId: Int64? = nil) {
            self.page = page
            self.perPage = perPage
            self.helpCenterId = helpCenterId
        }
    }
}

extension IntercomContracts1.HelpCenter.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var icon: String?
        public var translatedContent: Intercom.GroupTranslatedContent?
        public var parentId: String?
        public var helpCenterId: Int64?

        @inline(never)
        public init(
            name: String? = nil,
            description: String? = nil,
            icon: String? = nil,
            translatedContent: Intercom.GroupTranslatedContent? = nil,
            parentId: String? = nil,
            helpCenterId: Int64? = nil
        ) {
            self.name = name
            self.description = description
            self.icon = icon
            self.translatedContent = translatedContent
            self.parentId = parentId
            self.helpCenterId = helpCenterId
        }
    }
}

extension IntercomContracts1.HelpCenter.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var icon: String?
        public var translatedContent: Intercom.GroupTranslatedContent?
        public var parentId: String?
        public var helpCenterId: Int64?

        @inline(never)
        public init(
            name: String? = nil,
            description: String? = nil,
            icon: String? = nil,
            translatedContent: Intercom.GroupTranslatedContent? = nil,
            parentId: String? = nil,
            helpCenterId: Int64? = nil
        ) {
            self.name = name
            self.description = description
            self.icon = icon
            self.translatedContent = translatedContent
            self.parentId = parentId
            self.helpCenterId = helpCenterId
        }
    }
}
