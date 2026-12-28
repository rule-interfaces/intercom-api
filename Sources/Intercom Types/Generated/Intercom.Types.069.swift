public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HitlEventList: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var data: [Intercom.HitlEvent]?

        public init(type: String? = nil, data: [Intercom.HitlEvent]? = nil) {
            self.type = type
            self.data = data
        }
    }
}
