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

extension IntercomContracts1.HelpCenter.HelpCenters {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Redirects: Redirects.Interface, Sendable {
        public protocol Interface {
            func list(helpCenterId: String, _ query: IntercomContracts1.HelpCenter.HelpCenters.Redirects.Request.ListQuery) async throws(Intercom.Failure) -> Intercom.HelpCenterRedirectList
            func create(helpCenterId: String, _ request: IntercomContracts1.HelpCenter.HelpCenters.Redirects.Request.Create) async throws(Intercom.Failure) -> Intercom.HelpCenterRedirect
            func get(helpCenterId: String, id: String) async throws(Intercom.Failure) -> Intercom.HelpCenterRedirect
            func delete(helpCenterId: String, id: String) async throws(Intercom.Failure) -> Intercom.DeletedHelpCenterRedirectObject
        }
    }
}

extension IntercomContracts1.HelpCenter.HelpCenters.Redirects: HTTP.Interface {}

extension IntercomContracts1.HelpCenter.HelpCenters.Redirects.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "help_center/help_centers"
        \.helpCenterId
        "redirects"
        HTTP.Query.form(IntercomContracts1.HelpCenter.HelpCenters.Redirects.Request.ListQuery.self)
    }
}

extension IntercomContracts1.HelpCenter.HelpCenters.Redirects.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "help_center/help_centers"
        \.helpCenterId
        "redirects"
        HTTP.Body.json(IntercomContracts1.HelpCenter.HelpCenters.Redirects.Request.Create.self)
    }
}

extension IntercomContracts1.HelpCenter.HelpCenters.Redirects.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "help_center/help_centers"
        \.helpCenterId
        "redirects"
        \.id
    }
}

extension IntercomContracts1.HelpCenter.HelpCenters.Redirects.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "help_center/help_centers"
        \.helpCenterId
        "redirects"
        \.id
    }
}

extension IntercomContracts1.HelpCenter.HelpCenters.Redirects {
    public enum Request {}
}

extension IntercomContracts1.HelpCenter.HelpCenters.Redirects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension IntercomContracts1.HelpCenter.HelpCenters.Redirects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var fromUrl: String
        public var locale: String
        public var targetType: IntercomContracts1.HelpCenter.HelpCenters.Redirects.Request.Create.TargetType
        public var targetId: String?

        public init(fromUrl: String, locale: String, targetType: IntercomContracts1.HelpCenter.HelpCenters.Redirects.Request.Create.TargetType, targetId: String? = nil) {
            self.fromUrl = fromUrl
            self.locale = locale
            self.targetType = targetType
            self.targetId = targetId
        }
    }
}

extension IntercomContracts1.HelpCenter.HelpCenters.Redirects.Request.Create.TargetType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "article": .article
            case "collection": .collection
            case "help_center": .helpCenter
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .article: "article"
        case .collection: "collection"
        case .helpCenter: "help_center"
        case .other(let value): value
        }
    }
}

extension IntercomContracts1.HelpCenter.HelpCenters.Redirects.Request.Create {
    public enum TargetType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case article
        case collection
        case helpCenter
        case other(String)
    }
}
