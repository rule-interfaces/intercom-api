public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PagesLink: Hashable, Sendable, JSON.Coded {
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
