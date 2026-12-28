public import HTTP
public import HTTP_Router_Interface
public import Intercom_Contracts_1
public import Intercom_Contracts_2
public import Interface

extension IntercomContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var me: IntercomContracts1.Me { get }
            var macros: IntercomContracts1.Macros { get }
            var admins: IntercomContracts1.Admins { get }
            var officeHoursSchedules: IntercomContracts1.OfficeHoursSchedules { get }
            var ai: IntercomContracts1.Ai { get }
            var articles: IntercomContracts1.Articles { get }
            var awayStatusReasons: IntercomContracts1.AwayStatusReasons { get }
            var audiences: IntercomContracts1.Audiences { get }
            var export: IntercomContracts1.Export { get }
            var download: IntercomContracts1.Download { get }
            var fin: IntercomContracts1.Fin { get }
            var procedures: IntercomContracts1.Procedures { get }
            var helpCenter: IntercomContracts1.HelpCenter { get }
            var internalArticles: IntercomContracts1.InternalArticles { get }
            var folders: IntercomContracts1.Folders { get }
            var ipAllowlist: IntercomContracts1.IpAllowlist { get }
            var companies: IntercomContracts1.Companies { get }
            var contacts: IntercomContracts1.Contacts { get }
            var content: IntercomContracts2.Content { get }
            var contentSnippets: IntercomContracts2.ContentSnippets { get }
            var dynamicContents: IntercomContracts2.DynamicContents { get }
            var conversations: IntercomContracts2.Conversations { get }
            var customObjectInstances: IntercomContracts2.CustomObjectInstances { get }
            var dataAttributes: IntercomContracts2.DataAttributes { get }
            var authTokens: IntercomContracts2.AuthTokens { get }
            var dataConnectors: IntercomContracts2.DataConnectors { get }
            var ecommerce: IntercomContracts2.Ecommerce { get }
            var events: IntercomContracts2.Events { get }
            var jobs: IntercomContracts2.Jobs { get }
            var messages: IntercomContracts2.Messages { get }
            var news: IntercomContracts2.News { get }
            var roles: IntercomContracts2.Roles { get }
            var notes: IntercomContracts2.Notes { get }
            var segments: IntercomContracts2.Segments { get }
            var slaRules: IntercomContracts2.SlaRules { get }
            var subscriptionTypes: IntercomContracts2.SubscriptionTypes { get }
            var phoneCallRedirects: IntercomContracts2.PhoneCallRedirects { get }
            var calls: IntercomContracts2.Calls { get }
            var tags: IntercomContracts2.Tags { get }
            var teams: IntercomContracts2.Teams { get }
            var ticketStates: IntercomContracts2.TicketStates { get }
            var ticketTypes: IntercomContracts2.TicketTypes { get }
            var tickets: IntercomContracts2.Tickets { get }
            var visitors: IntercomContracts2.Visitors { get }
            var brands: IntercomContracts2.Brands { get }
            var emails: IntercomContracts2.Emails { get }
            var finVoice: IntercomContracts2.FinVoice { get }
        }
    }
}

extension IntercomContracts.API: HTTP.Interface {}

extension IntercomContracts.API {
    public typealias Me = IntercomContracts1.Me
}

extension IntercomContracts.API {
    public typealias Macros = IntercomContracts1.Macros
}

extension IntercomContracts.API {
    public typealias Admins = IntercomContracts1.Admins
}

extension IntercomContracts.API {
    public typealias OfficeHoursSchedules = IntercomContracts1.OfficeHoursSchedules
}

extension IntercomContracts.API {
    public typealias Ai = IntercomContracts1.Ai
}

extension IntercomContracts.API {
    public typealias Articles = IntercomContracts1.Articles
}

extension IntercomContracts.API {
    public typealias AwayStatusReasons = IntercomContracts1.AwayStatusReasons
}

extension IntercomContracts.API {
    public typealias Audiences = IntercomContracts1.Audiences
}

extension IntercomContracts.API {
    public typealias Export = IntercomContracts1.Export
}

extension IntercomContracts.API {
    public typealias Download = IntercomContracts1.Download
}

extension IntercomContracts.API {
    public typealias Fin = IntercomContracts1.Fin
}

extension IntercomContracts.API {
    public typealias Procedures = IntercomContracts1.Procedures
}

extension IntercomContracts.API {
    public typealias HelpCenter = IntercomContracts1.HelpCenter
}

extension IntercomContracts.API {
    public typealias InternalArticles = IntercomContracts1.InternalArticles
}

extension IntercomContracts.API {
    public typealias Folders = IntercomContracts1.Folders
}

extension IntercomContracts.API {
    public typealias IpAllowlist = IntercomContracts1.IpAllowlist
}

extension IntercomContracts.API {
    public typealias Companies = IntercomContracts1.Companies
}

extension IntercomContracts.API {
    public typealias Contacts = IntercomContracts1.Contacts
}

extension IntercomContracts.API {
    public typealias Content = IntercomContracts2.Content
}

extension IntercomContracts.API {
    public typealias ContentSnippets = IntercomContracts2.ContentSnippets
}

extension IntercomContracts.API {
    public typealias DynamicContents = IntercomContracts2.DynamicContents
}

extension IntercomContracts.API {
    public typealias Conversations = IntercomContracts2.Conversations
}

extension IntercomContracts.API {
    public typealias CustomObjectInstances = IntercomContracts2.CustomObjectInstances
}

extension IntercomContracts.API {
    public typealias DataAttributes = IntercomContracts2.DataAttributes
}

extension IntercomContracts.API {
    public typealias AuthTokens = IntercomContracts2.AuthTokens
}

extension IntercomContracts.API {
    public typealias DataConnectors = IntercomContracts2.DataConnectors
}

extension IntercomContracts.API {
    public typealias Ecommerce = IntercomContracts2.Ecommerce
}

extension IntercomContracts.API {
    public typealias Events = IntercomContracts2.Events
}

extension IntercomContracts.API {
    public typealias Jobs = IntercomContracts2.Jobs
}

extension IntercomContracts.API {
    public typealias Messages = IntercomContracts2.Messages
}

extension IntercomContracts.API {
    public typealias News = IntercomContracts2.News
}

extension IntercomContracts.API {
    public typealias Roles = IntercomContracts2.Roles
}

extension IntercomContracts.API {
    public typealias Notes = IntercomContracts2.Notes
}

extension IntercomContracts.API {
    public typealias Segments = IntercomContracts2.Segments
}

extension IntercomContracts.API {
    public typealias SlaRules = IntercomContracts2.SlaRules
}

extension IntercomContracts.API {
    public typealias SubscriptionTypes = IntercomContracts2.SubscriptionTypes
}

extension IntercomContracts.API {
    public typealias PhoneCallRedirects = IntercomContracts2.PhoneCallRedirects
}

extension IntercomContracts.API {
    public typealias Calls = IntercomContracts2.Calls
}

extension IntercomContracts.API {
    public typealias Tags = IntercomContracts2.Tags
}

extension IntercomContracts.API {
    public typealias Teams = IntercomContracts2.Teams
}

extension IntercomContracts.API {
    public typealias TicketStates = IntercomContracts2.TicketStates
}

extension IntercomContracts.API {
    public typealias TicketTypes = IntercomContracts2.TicketTypes
}

extension IntercomContracts.API {
    public typealias Tickets = IntercomContracts2.Tickets
}

extension IntercomContracts.API {
    public typealias Visitors = IntercomContracts2.Visitors
}

extension IntercomContracts.API {
    public typealias Brands = IntercomContracts2.Brands
}

extension IntercomContracts.API {
    public typealias Emails = IntercomContracts2.Emails
}

extension IntercomContracts.API {
    public typealias FinVoice = IntercomContracts2.FinVoice
}
