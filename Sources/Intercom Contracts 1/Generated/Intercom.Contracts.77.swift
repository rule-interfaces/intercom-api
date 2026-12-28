public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts1.Contacts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            var delete: IntercomContracts1.Contacts.Bulk.Delete { get }
            func create(_ request: IntercomContracts1.Contacts.Bulk.Request.Create) async throws(Intercom.Failure) -> Intercom.ContactsBulkJob
            func update(_ request: IntercomContracts1.Contacts.Bulk.Request.Update) async throws(Intercom.Failure) -> Intercom.ContactsBulkJob
            func get(id: String) async throws(Intercom.Failure) -> Intercom.ContactsBulkJob
        }
    }
}

extension IntercomContracts1.Contacts.Bulk: HTTP.Interface {}

extension IntercomContracts1.Contacts.Bulk.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "contacts/bulk"
        HTTP.Body.json(IntercomContracts1.Contacts.Bulk.Request.Create.self)
    }
}

extension IntercomContracts1.Contacts.Bulk.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "contacts/bulk"
        HTTP.Body.json(IntercomContracts1.Contacts.Bulk.Request.Update.self)
    }
}

extension IntercomContracts1.Contacts.Bulk.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "contacts/bulk"
        \.id
    }
}

extension IntercomContracts1.Contacts.Bulk {
    public enum Request {}
}

extension IntercomContracts1.Contacts.Bulk.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var contacts: [IntercomContracts1.Contacts.Bulk.Request.Create.Contacts]
        public var job: IntercomContracts1.Contacts.Bulk.Request.Create.Job?

        public init(contacts: [IntercomContracts1.Contacts.Bulk.Request.Create.Contacts], job: IntercomContracts1.Contacts.Bulk.Request.Create.Job? = nil) {
            self.contacts = contacts
            self.job = job
        }
    }
}

extension IntercomContracts1.Contacts.Bulk.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var contacts: [IntercomContracts1.Contacts.Bulk.Request.Update.Contacts]
        public var job: IntercomContracts1.Contacts.Bulk.Request.Update.Job?

        public init(contacts: [IntercomContracts1.Contacts.Bulk.Request.Update.Contacts], job: IntercomContracts1.Contacts.Bulk.Request.Update.Job? = nil) {
            self.contacts = contacts
            self.job = job
        }
    }
}

extension IntercomContracts1.Contacts.Bulk.Request.Create.Contacts.Tags {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension IntercomContracts1.Contacts.Bulk.Request.Create.Contacts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Companies: Hashable, Sendable, JSON.Coded {
        public var companyId: String
        public var name: String?

        public init(companyId: String, name: String? = nil) {
            self.companyId = companyId
            self.name = name
        }
    }
}

extension IntercomContracts1.Contacts.Bulk.Request.Create.Contacts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tags: Hashable, Sendable, JSON.Coded {
        public var add: [IntercomContracts1.Contacts.Bulk.Request.Create.Contacts.Tags.Add]?

        public init(add: [IntercomContracts1.Contacts.Bulk.Request.Create.Contacts.Tags.Add]? = nil) {
            self.add = add
        }
    }
}

extension IntercomContracts1.Contacts.Bulk.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contacts: Hashable, Sendable, JSON.Coded {
        public var externalId: String?
        public var email: String?
        public var emailVerified: Bool?
        public var name: String?
        public var role: String?
        public var phone: String?
        public var avatar: String?
        public var languageOverride: String?
        public var customAttributes: JSON?
        public var signedUpAt: Int64?
        public var lastSeenAt: Int64?
        public var ownerId: String?
        public var unsubscribedFromEmails: Bool?
        public var companies: [IntercomContracts1.Contacts.Bulk.Request.Create.Contacts.Companies]?
        public var tags: IntercomContracts1.Contacts.Bulk.Request.Create.Contacts.Tags?

        public init(
            externalId: String? = nil,
            email: String? = nil,
            emailVerified: Bool? = nil,
            name: String? = nil,
            role: String? = nil,
            phone: String? = nil,
            avatar: String? = nil,
            languageOverride: String? = nil,
            customAttributes: JSON? = nil,
            signedUpAt: Int64? = nil,
            lastSeenAt: Int64? = nil,
            ownerId: String? = nil,
            unsubscribedFromEmails: Bool? = nil,
            companies: [IntercomContracts1.Contacts.Bulk.Request.Create.Contacts.Companies]? = nil,
            tags: IntercomContracts1.Contacts.Bulk.Request.Create.Contacts.Tags? = nil
        ) {
            self.externalId = externalId
            self.email = email
            self.emailVerified = emailVerified
            self.name = name
            self.role = role
            self.phone = phone
            self.avatar = avatar
            self.languageOverride = languageOverride
            self.customAttributes = customAttributes
            self.signedUpAt = signedUpAt
            self.lastSeenAt = lastSeenAt
            self.ownerId = ownerId
            self.unsubscribedFromEmails = unsubscribedFromEmails
            self.companies = companies
            self.tags = tags
        }
    }
}

extension IntercomContracts1.Contacts.Bulk.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Job: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension IntercomContracts1.Contacts.Bulk.Request.Update.Contacts.Tags {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension IntercomContracts1.Contacts.Bulk.Request.Update.Contacts.Tags {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Remove: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension IntercomContracts1.Contacts.Bulk.Request.Update.Contacts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Companies: Hashable, Sendable, JSON.Coded {
        public var companyId: String
        public var name: String?
        public var remove: Bool?

        public init(companyId: String, name: String? = nil, remove: Bool? = nil) {
            self.companyId = companyId
            self.name = name
            self.remove = remove
        }
    }
}

extension IntercomContracts1.Contacts.Bulk.Request.Update.Contacts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tags: Hashable, Sendable, JSON.Coded {
        public var add: [IntercomContracts1.Contacts.Bulk.Request.Update.Contacts.Tags.Add]?
        public var remove: [IntercomContracts1.Contacts.Bulk.Request.Update.Contacts.Tags.Remove]?

        public init(add: [IntercomContracts1.Contacts.Bulk.Request.Update.Contacts.Tags.Add]? = nil, remove: [IntercomContracts1.Contacts.Bulk.Request.Update.Contacts.Tags.Remove]? = nil) {
            self.add = add
            self.remove = remove
        }
    }
}

extension IntercomContracts1.Contacts.Bulk.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contacts: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var role: String?
        public var signedUpAt: Int64?
        public var lastSeenAt: Int64?
        public var smsConsent: Bool?
        public var unsubscribedFromSms: Bool?
        public var externalId: String?
        public var email: String?
        public var emailVerified: Bool?
        public var name: String?
        public var phone: String?
        public var avatar: String?
        public var ownerId: String?
        public var unsubscribedFromEmails: Bool?
        public var languageOverride: String?
        public var customAttributes: JSON?
        public var companies: [IntercomContracts1.Contacts.Bulk.Request.Update.Contacts.Companies]?
        public var tags: IntercomContracts1.Contacts.Bulk.Request.Update.Contacts.Tags?

        public init(
            id: String,
            role: String? = nil,
            signedUpAt: Int64? = nil,
            lastSeenAt: Int64? = nil,
            smsConsent: Bool? = nil,
            unsubscribedFromSms: Bool? = nil,
            externalId: String? = nil,
            email: String? = nil,
            emailVerified: Bool? = nil,
            name: String? = nil,
            phone: String? = nil,
            avatar: String? = nil,
            ownerId: String? = nil,
            unsubscribedFromEmails: Bool? = nil,
            languageOverride: String? = nil,
            customAttributes: JSON? = nil,
            companies: [IntercomContracts1.Contacts.Bulk.Request.Update.Contacts.Companies]? = nil,
            tags: IntercomContracts1.Contacts.Bulk.Request.Update.Contacts.Tags? = nil
        ) {
            self.id = id
            self.role = role
            self.signedUpAt = signedUpAt
            self.lastSeenAt = lastSeenAt
            self.smsConsent = smsConsent
            self.unsubscribedFromSms = unsubscribedFromSms
            self.externalId = externalId
            self.email = email
            self.emailVerified = emailVerified
            self.name = name
            self.phone = phone
            self.avatar = avatar
            self.ownerId = ownerId
            self.unsubscribedFromEmails = unsubscribedFromEmails
            self.languageOverride = languageOverride
            self.customAttributes = customAttributes
            self.companies = companies
            self.tags = tags
        }
    }
}

extension IntercomContracts1.Contacts.Bulk.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Job: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}
