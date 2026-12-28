public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomObjectInstanceList: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var instances: [Intercom.CustomObjectInstance?]?

        public init(type: String? = nil, instances: [Intercom.CustomObjectInstance?]? = nil) {
            self.type = type
            self.instances = instances
        }
    }
}
