public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IpAllowlist: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var enabled: Bool?
        public var ipAllowlist: [String]?

        public init(type: String? = nil, enabled: Bool? = nil, ipAllowlist: [String]? = nil) {
            self.type = type
            self.enabled = enabled
            self.ipAllowlist = ipAllowlist
        }
    }
}
