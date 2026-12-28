public import Coder
public import IETF_RFC_3986
public import Intercom_Types_1
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationParts: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var conversationParts: [Intercom.ConversationPart]?
        public var totalCount: Int64?
        public var pages: Intercom.ConversationParts.Pages?

        public init(type: String? = nil, conversationParts: [Intercom.ConversationPart]? = nil, totalCount: Int64? = nil, pages: Intercom.ConversationParts.Pages? = nil) {
            self.type = type
            self.conversationParts = conversationParts
            self.totalCount = totalCount
            self.pages = pages
        }
    }
}

extension Intercom.ConversationParts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pages: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var page: Int64?
        public var next: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var prev: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var perPage: Int64?
        public var totalPages: Int64?

        public init(
            type: String? = nil,
            page: Int64? = nil,
            next: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            prev: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            perPage: Int64? = nil,
            totalPages: Int64? = nil
        ) {
            self.type = type
            self.page = page
            self.next = next
            self.prev = prev
            self.perPage = perPage
            self.totalPages = totalPages
        }
    }
}
