public import Coder
public import IETF_RFC_3986
public import Intercom_Types_1
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactSubscriptionTypes: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var data: [Intercom.AddressableList]?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var totalCount: Int64?
        public var hasMore: Bool?

        public init(type: String? = nil, data: [Intercom.AddressableList]? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, totalCount: Int64? = nil, hasMore: Bool? = nil) {
            self.type = type
            self.data = data
            self.url = url
            self.totalCount = totalCount
            self.hasMore = hasMore
        }
    }
}
