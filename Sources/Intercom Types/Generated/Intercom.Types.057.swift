public import Coder
public import IETF_RFC_3986
public import Intercom_Types_1
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentSearchResponse: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var totalCount: Int64?
        public var pages: Intercom.ContentSearchResponse.Pages?
        public var data: [Intercom.ContentSearchResult]?

        public init(type: String? = nil, totalCount: Int64? = nil, pages: Intercom.ContentSearchResponse.Pages? = nil, data: [Intercom.ContentSearchResult]? = nil) {
            self.type = type
            self.totalCount = totalCount
            self.pages = pages
            self.data = data
        }
    }
}

extension Intercom.ContentSearchResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pages: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var page: Int64?
        public var perPage: Int64?
        public var totalPages: Int64?
        public var next: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var prev: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            type: String? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            totalPages: Int64? = nil,
            next: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            prev: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.type = type
            self.page = page
            self.perPage = perPage
            self.totalPages = totalPages
            self.next = next
            self.prev = prev
        }
    }
}
