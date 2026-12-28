public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateContactRequest: Hashable, Sendable, JSON.Coded {
        public var role: String?
        public var externalId: String?
        public var email: String?
        public var emailVerified: Bool?
        public var phone: String?
        public var name: String?
        public var avatar: String?
        public var signedUpAt: Int64?
        public var lastSeenAt: Int64?
        public var ownerId: String?
        public var unsubscribedFromEmails: Bool?
        public var smsConsent: Bool?
        public var unsubscribedFromSms: Bool?
        public var languageOverride: String?
        public var customAttributes: JSON?

        public init(
            role: String? = nil,
            externalId: String? = nil,
            email: String? = nil,
            emailVerified: Bool? = nil,
            phone: String? = nil,
            name: String? = nil,
            avatar: String? = nil,
            signedUpAt: Int64? = nil,
            lastSeenAt: Int64? = nil,
            ownerId: String? = nil,
            unsubscribedFromEmails: Bool? = nil,
            smsConsent: Bool? = nil,
            unsubscribedFromSms: Bool? = nil,
            languageOverride: String? = nil,
            customAttributes: JSON? = nil
        ) {
            self.role = role
            self.externalId = externalId
            self.email = email
            self.emailVerified = emailVerified
            self.phone = phone
            self.name = name
            self.avatar = avatar
            self.signedUpAt = signedUpAt
            self.lastSeenAt = lastSeenAt
            self.ownerId = ownerId
            self.unsubscribedFromEmails = unsubscribedFromEmails
            self.smsConsent = smsConsent
            self.unsubscribedFromSms = unsubscribedFromSms
            self.languageOverride = languageOverride
            self.customAttributes = customAttributes
        }
    }
}
