public import Coder
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension IntercomContracts1.Contacts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Merge: Merge.Interface, Sendable {
        public protocol Interface {
            var preview: IntercomContracts1.Contacts.Merge.Preview { get }
            func create(
                _ query: IntercomContracts1.Contacts.Merge.Request.CreateQuery,
                _ request: IntercomContracts1.Contacts.Merge.Request.Create
            ) async throws(Intercom.Failure) -> IntercomContracts1.Contacts.Merge.Reply.Create
        }
    }
}

extension IntercomContracts1.Contacts.Merge: HTTP.Interface {}

extension IntercomContracts1.Contacts.Merge.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "contacts/merge"
        HTTP.Query.form(IntercomContracts1.Contacts.Merge.Request.CreateQuery.self)
        HTTP.Body.json(IntercomContracts1.Contacts.Merge.Request.Create.self)
    }
}

extension IntercomContracts1.Contacts.Merge {
    public enum Request {}
}

extension IntercomContracts1.Contacts.Merge.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var includeMergeHistory: Bool?

        public init(includeMergeHistory: Bool? = nil) {
            self.includeMergeHistory = includeMergeHistory
        }
    }
}

extension IntercomContracts1.Contacts.Merge.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var from: String
        public var into: String
        public var skipDuplicateValidation: Bool?

        public init(from: String, into: String, skipDuplicateValidation: Bool? = nil) {
            self.from = from
            self.into = into
            self.skipDuplicateValidation = skipDuplicateValidation
        }
    }
}

extension IntercomContracts1.Contacts.Merge {
    public enum Reply {}
}

extension IntercomContracts1.Contacts.Merge.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var enabledPushMessaging: Bool?
        public var type: String?
        public var id: String?
        public var externalId: String?
        public var workspaceId: String?
        public var role: String?
        public var email: String?
        public var emailDomain: String?
        public var emailVerified: Bool?
        public var phone: String?
        public var whatsappNumber: String?
        public var name: String?
        public var ownerId: String?
        public var hasHardBounced: Bool?
        public var markedEmailAsSpam: Bool?
        public var unsubscribedFromEmails: Bool?
        public var createdAt: Int64?
        public var updatedAt: Int64?
        public var signedUpAt: Int64?
        public var lastSeenAt: Int64?
        public var lastRepliedAt: Int64?
        public var lastContactedAt: Int64?
        public var lastEmailOpenedAt: Int64?
        public var lastEmailClickedAt: Int64?
        public var languageOverride: String?
        public var browser: String?
        public var browserVersion: String?
        public var browserLanguage: String?
        public var os: String?
        public var androidAppName: String?
        public var androidAppVersion: String?
        public var androidDevice: String?
        public var androidOsVersion: String?
        public var androidSdkVersion: String?
        public var androidLastSeenAt: Int64?
        public var iosAppName: String?
        public var iosAppVersion: String?
        public var iosDevice: String?
        public var iosOsVersion: String?
        public var iosSdkVersion: String?
        public var iosLastSeenAt: Int64?
        public var customAttributes: JSON?
        public var avatar: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var tags: Intercom.ContactTags?
        public var notes: Intercom.ContactNotes?
        public var companies: Intercom.ContactCompanies?
        public var location: Intercom.ContactLocation?
        public var socialProfiles: Intercom.ContactSocialProfiles?
        public var optedOutSubscriptionTypes: Intercom.ContactSubscriptionTypes?
        public var optedInSubscriptionTypes: Intercom.ContactSubscriptionTypes?
        public var utmCampaign: String?
        public var utmContent: String?
        public var utmMedium: String?
        public var utmSource: String?
        public var utmTerm: String?
        public var referrer: String?
        public var smsConsent: Bool?
        public var unsubscribedFromSms: Bool?
        public var mergeHistory: [Intercom.MergeHistoryItem]?

        @inline(never)
        public init(
            enabledPushMessaging: Bool? = nil,
            type: String? = nil,
            id: String? = nil,
            externalId: String? = nil,
            workspaceId: String? = nil,
            role: String? = nil,
            email: String? = nil,
            emailDomain: String? = nil,
            emailVerified: Bool? = nil,
            phone: String? = nil,
            whatsappNumber: String? = nil,
            name: String? = nil,
            ownerId: String? = nil,
            hasHardBounced: Bool? = nil,
            markedEmailAsSpam: Bool? = nil,
            unsubscribedFromEmails: Bool? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil,
            signedUpAt: Int64? = nil,
            lastSeenAt: Int64? = nil,
            lastRepliedAt: Int64? = nil,
            lastContactedAt: Int64? = nil,
            lastEmailOpenedAt: Int64? = nil,
            lastEmailClickedAt: Int64? = nil,
            languageOverride: String? = nil,
            browser: String? = nil,
            browserVersion: String? = nil,
            browserLanguage: String? = nil,
            os: String? = nil,
            androidAppName: String? = nil,
            androidAppVersion: String? = nil,
            androidDevice: String? = nil,
            androidOsVersion: String? = nil,
            androidSdkVersion: String? = nil,
            androidLastSeenAt: Int64? = nil,
            iosAppName: String? = nil,
            iosAppVersion: String? = nil,
            iosDevice: String? = nil,
            iosOsVersion: String? = nil,
            iosSdkVersion: String? = nil,
            iosLastSeenAt: Int64? = nil,
            customAttributes: JSON? = nil,
            avatar: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            tags: Intercom.ContactTags? = nil,
            notes: Intercom.ContactNotes? = nil,
            companies: Intercom.ContactCompanies? = nil,
            location: Intercom.ContactLocation? = nil,
            socialProfiles: Intercom.ContactSocialProfiles? = nil,
            optedOutSubscriptionTypes: Intercom.ContactSubscriptionTypes? = nil,
            optedInSubscriptionTypes: Intercom.ContactSubscriptionTypes? = nil,
            utmCampaign: String? = nil,
            utmContent: String? = nil,
            utmMedium: String? = nil,
            utmSource: String? = nil,
            utmTerm: String? = nil,
            referrer: String? = nil,
            smsConsent: Bool? = nil,
            unsubscribedFromSms: Bool? = nil,
            mergeHistory: [Intercom.MergeHistoryItem]? = nil
        ) {
            self.enabledPushMessaging = enabledPushMessaging
            self.type = type
            self.id = id
            self.externalId = externalId
            self.workspaceId = workspaceId
            self.role = role
            self.email = email
            self.emailDomain = emailDomain
            self.emailVerified = emailVerified
            self.phone = phone
            self.whatsappNumber = whatsappNumber
            self.name = name
            self.ownerId = ownerId
            self.hasHardBounced = hasHardBounced
            self.markedEmailAsSpam = markedEmailAsSpam
            self.unsubscribedFromEmails = unsubscribedFromEmails
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.signedUpAt = signedUpAt
            self.lastSeenAt = lastSeenAt
            self.lastRepliedAt = lastRepliedAt
            self.lastContactedAt = lastContactedAt
            self.lastEmailOpenedAt = lastEmailOpenedAt
            self.lastEmailClickedAt = lastEmailClickedAt
            self.languageOverride = languageOverride
            self.browser = browser
            self.browserVersion = browserVersion
            self.browserLanguage = browserLanguage
            self.os = os
            self.androidAppName = androidAppName
            self.androidAppVersion = androidAppVersion
            self.androidDevice = androidDevice
            self.androidOsVersion = androidOsVersion
            self.androidSdkVersion = androidSdkVersion
            self.androidLastSeenAt = androidLastSeenAt
            self.iosAppName = iosAppName
            self.iosAppVersion = iosAppVersion
            self.iosDevice = iosDevice
            self.iosOsVersion = iosOsVersion
            self.iosSdkVersion = iosSdkVersion
            self.iosLastSeenAt = iosLastSeenAt
            self.customAttributes = customAttributes
            self.avatar = avatar
            self.tags = tags
            self.notes = notes
            self.companies = companies
            self.location = location
            self.socialProfiles = socialProfiles
            self.optedOutSubscriptionTypes = optedOutSubscriptionTypes
            self.optedInSubscriptionTypes = optedInSubscriptionTypes
            self.utmCampaign = utmCampaign
            self.utmContent = utmContent
            self.utmMedium = utmMedium
            self.utmSource = utmSource
            self.utmTerm = utmTerm
            self.referrer = referrer
            self.smsConsent = smsConsent
            self.unsubscribedFromSms = unsubscribedFromSms
            self.mergeHistory = mergeHistory
        }
    }
}
