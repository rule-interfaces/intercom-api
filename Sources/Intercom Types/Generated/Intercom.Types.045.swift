public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagList: Hashable, Sendable, JSON.Coded {
        public var data: [Intercom.Tag]
        public var type: String?

        public init(data: [Intercom.Tag], type: String? = nil) {
            self.data = data
            self.type = type
        }
    }
}
