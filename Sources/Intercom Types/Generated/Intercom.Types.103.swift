public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailList: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var data: [Intercom.EmailSetting]?

        public init(type: String? = nil, data: [Intercom.EmailSetting]? = nil) {
            self.type = type
            self.data = data
        }
    }
}
