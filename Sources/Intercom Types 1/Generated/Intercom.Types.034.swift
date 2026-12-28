public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BannerDismiss: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var viewId: String?
        public var dismissed: Bool?

        public init(type: String? = nil, viewId: String? = nil, dismissed: Bool? = nil) {
            self.type = type
            self.viewId = viewId
            self.dismissed = dismissed
        }
    }
}
