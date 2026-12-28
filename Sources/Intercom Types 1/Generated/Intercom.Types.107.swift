public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SocialProfile: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var name: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(type: String? = nil, name: String? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.type = type
            self.name = name
            self.url = url
        }
    }
}
