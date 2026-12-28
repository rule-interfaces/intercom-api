public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailMessageMetadata: Hashable, Sendable, JSON.Coded {
        public var subject: String?
        public var emailAddressHeaders: [Intercom.EmailAddressHeader]?
        public var messageId: String?

        public init(subject: String? = nil, emailAddressHeaders: [Intercom.EmailAddressHeader]? = nil, messageId: String? = nil) {
            self.subject = subject
            self.emailAddressHeaders = emailAddressHeaders
            self.messageId = messageId
        }
    }
}
