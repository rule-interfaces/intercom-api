public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompanyData: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(id: String? = nil, type: String? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.id = id
            self.type = type
            self.url = url
        }
    }
}
