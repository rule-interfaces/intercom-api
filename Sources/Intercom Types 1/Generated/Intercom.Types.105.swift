public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressableList: Hashable, Sendable, JSON.Coded {
        public var type: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var id: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(type: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, id: String? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.type = type
            self.id = id
            self.url = url
        }
    }
}
