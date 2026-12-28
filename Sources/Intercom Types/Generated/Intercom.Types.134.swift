public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceEmailMessageMetadata: Hashable, Sendable, JSON.Coded {
        public var messageId: String?
        public var subject: String?
        public var emailAddressHeaders: [Intercom.EmailAddressHeader]?
        public var history: String?

        public init(messageId: String? = nil, subject: String? = nil, emailAddressHeaders: [Intercom.EmailAddressHeader]? = nil, history: String? = nil) {
            self.messageId = messageId
            self.subject = subject
            self.emailAddressHeaders = emailAddressHeaders
            self.history = history
        }
    }
}
