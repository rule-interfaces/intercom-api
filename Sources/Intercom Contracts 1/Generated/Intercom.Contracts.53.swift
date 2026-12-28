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

extension IntercomContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Folders: Folders.Interface, Sendable {
        public protocol Interface {
            func list(_ query: IntercomContracts1.Folders.Request.ListQuery) async throws(Intercom.Failure) -> IntercomContracts1.Folders.Reply.List
            func create(_ request: IntercomContracts1.Folders.Request.Create) async throws(Intercom.Failure) -> Intercom.Folder
            func get(id: Int64) async throws(Intercom.Failure) -> Intercom.Folder
            func update(id: Int64, _ request: IntercomContracts1.Folders.Request.Update) async throws(Intercom.Failure) -> Intercom.Folder
            func delete(id: Int64) async throws(Intercom.Failure) -> Intercom.DeletedFolderObject
        }
    }
}

extension IntercomContracts1.Folders: HTTP.Interface {}

extension IntercomContracts1.Folders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "folders"
        HTTP.Query.form(IntercomContracts1.Folders.Request.ListQuery.self)
    }
}

extension IntercomContracts1.Folders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "folders"
        HTTP.Body.json(IntercomContracts1.Folders.Request.Create.self)
    }
}

extension IntercomContracts1.Folders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "folders"
        \.id
    }
}

extension IntercomContracts1.Folders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "folders"
        \.id
        HTTP.Body.json(IntercomContracts1.Folders.Request.Update.self)
    }
}

extension IntercomContracts1.Folders.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "folders"
        \.id
    }
}

extension IntercomContracts1.Folders {
    public enum Request {}
}

extension IntercomContracts1.Folders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var parentFolderId: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil, parentFolderId: Int64? = nil) {
            self.page = page
            self.perPage = perPage
            self.parentFolderId = parentFolderId
        }
    }
}

extension IntercomContracts1.Folders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var folder: IntercomContracts1.Folders.Request.Create.Folder

        public init(folder: IntercomContracts1.Folders.Request.Create.Folder) {
            self.folder = folder
        }
    }
}

extension IntercomContracts1.Folders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var folder: IntercomContracts1.Folders.Request.Update.Folder

        public init(folder: IntercomContracts1.Folders.Request.Update.Folder) {
            self.folder = folder
        }
    }
}

extension IntercomContracts1.Folders {
    public enum Reply {}
}

extension IntercomContracts1.Folders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var data: [Intercom.Folder]?
        public var totalCount: Int64?
        public var pages: Intercom.PagesLink?

        public init(type: String? = nil, data: [Intercom.Folder]? = nil, totalCount: Int64? = nil, pages: Intercom.PagesLink? = nil) {
            self.type = type
            self.data = data
            self.totalCount = totalCount
            self.pages = pages
        }
    }
}

extension IntercomContracts1.Folders.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Folder: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var emoji: String?
        public var parentFolderId: Int64?

        public init(name: String, description: String? = nil, emoji: String? = nil, parentFolderId: Int64? = nil) {
            self.name = name
            self.description = description
            self.emoji = emoji
            self.parentFolderId = parentFolderId
        }
    }
}

extension IntercomContracts1.Folders.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Folder: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var emoji: String?
        public var parentFolderId: Int64?

        public init(name: String? = nil, description: String? = nil, emoji: String? = nil, parentFolderId: Int64? = nil) {
            self.name = name
            self.description = description
            self.emoji = emoji
            self.parentFolderId = parentFolderId
        }
    }
}
