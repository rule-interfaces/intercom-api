public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Interface
import JSON

extension IntercomContracts2.Conversations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SideConversations: SideConversations.Interface, Sendable {
        public protocol Interface {
            func list(conversationId: String, _ query: IntercomContracts2.Conversations.SideConversations.Request.ListQuery) async throws(Intercom.Failure) -> Intercom.SideConversationList
        }
    }
}

extension IntercomContracts2.Conversations.SideConversations: HTTP.Interface {}

extension IntercomContracts2.Conversations.SideConversations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("conversations/attributes/{}")
        "conversations"
        \.conversationId
        "side_conversations"
        HTTP.Query.form(IntercomContracts2.Conversations.SideConversations.Request.ListQuery.self)
    }
}

extension IntercomContracts2.Conversations.SideConversations {
    public enum Request {}
}

extension IntercomContracts2.Conversations.SideConversations.Request {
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
