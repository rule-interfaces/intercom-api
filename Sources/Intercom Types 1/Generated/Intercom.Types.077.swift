import Coder_Macros
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneSwitch: Hashable, Sendable, JSON.Coded {
        @Absent(Intercom.PhoneSwitch.TypeValue.phoneCallRedirect)
        public let type: Intercom.PhoneSwitch.TypeValue
        public var url: String?

        public init(url: String? = nil) {
            self.url = url
            self.type = .phoneCallRedirect
        }

        private init(type: Intercom.PhoneSwitch.TypeValue, url: String?) {
            self.type = type
            self.url = url
        }
    }
}

extension Intercom.PhoneSwitch.TypeValue {
    public var description: String { rawValue }
}

extension Intercom.PhoneSwitch {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case phoneCallRedirect = "phone_call_redirect"
    }
}
