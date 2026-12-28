public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionType: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var state: Intercom.SubscriptionType.State?
        public var defaultTranslation: Intercom.Translation?
        public var translations: [Intercom.Translation]?
        public var consentType: Intercom.SubscriptionType.ConsentType?
        public var contentTypes: [Intercom.SubscriptionType.ContentTypes]?

        public init(
            type: String? = nil,
            id: String? = nil,
            state: Intercom.SubscriptionType.State? = nil,
            defaultTranslation: Intercom.Translation? = nil,
            translations: [Intercom.Translation]? = nil,
            consentType: Intercom.SubscriptionType.ConsentType? = nil,
            contentTypes: [Intercom.SubscriptionType.ContentTypes]? = nil
        ) {
            self.type = type
            self.id = id
            self.state = state
            self.defaultTranslation = defaultTranslation
            self.translations = translations
            self.consentType = consentType
            self.contentTypes = contentTypes
        }
    }
}

extension Intercom.SubscriptionType.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "live": .live
            case "draft": .draft
            case "archived": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .live: "live"
        case .draft: "draft"
        case .archived: "archived"
        case .other(let value): value
        }
    }
}

extension Intercom.SubscriptionType.ConsentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "opt_out": .optOut
            case "opt_in": .optIn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .optOut: "opt_out"
        case .optIn: "opt_in"
        case .other(let value): value
        }
    }
}

extension Intercom.SubscriptionType.ContentTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "email": .email
            case "sms_message": .smsMessage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "email"
        case .smsMessage: "sms_message"
        case .other(let value): value
        }
    }
}

extension Intercom.SubscriptionType {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case live
        case draft
        case archived
        case other(String)
    }
}

extension Intercom.SubscriptionType {
    public enum ConsentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case optOut
        case optIn
        case other(String)
    }
}

extension Intercom.SubscriptionType {
    public enum ContentTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case smsMessage
        case other(String)
    }
}
