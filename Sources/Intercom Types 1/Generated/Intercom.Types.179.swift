public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiAgentEventOtpEmailVerificationFailed: Hashable, Sendable, JSON.Coded {
        public var event: Intercom.AiAgentEventOtpEmailVerificationFailed.Event

        public init(event: Intercom.AiAgentEventOtpEmailVerificationFailed.Event) {
            self.event = event
        }
    }
}

extension Intercom.AiAgentEventOtpEmailVerificationFailed.Event.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OtpEmailVerificationFailed: Hashable, Sendable, JSON.Coded {
        public var reason: String?

        public init(reason: String? = nil) {
            self.reason = reason
        }
    }
}

extension Intercom.AiAgentEventOtpEmailVerificationFailed.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var otpEmailVerificationFailed: Intercom.AiAgentEventOtpEmailVerificationFailed.Event.Data.OtpEmailVerificationFailed?

        public init(otpEmailVerificationFailed: Intercom.AiAgentEventOtpEmailVerificationFailed.Event.Data.OtpEmailVerificationFailed? = nil) {
            self.otpEmailVerificationFailed = otpEmailVerificationFailed
        }
    }
}

extension Intercom.AiAgentEventOtpEmailVerificationFailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Event: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var value: String?
        public var data: Intercom.AiAgentEventOtpEmailVerificationFailed.Event.Data?

        public init(type: String? = nil, value: String? = nil, data: Intercom.AiAgentEventOtpEmailVerificationFailed.Event.Data? = nil) {
            self.type = type
            self.value = value
            self.data = data
        }
    }
}
