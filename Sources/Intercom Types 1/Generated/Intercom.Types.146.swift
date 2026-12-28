public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MergePreviewReason: Hashable, Sendable, JSON.Coded {
        public var code: Intercom.MergePreviewReason.Code?
        public var message: String?

        public init(code: Intercom.MergePreviewReason.Code? = nil, message: String? = nil) {
            self.code = code
            self.message = message
        }
    }
}

extension Intercom.MergePreviewReason.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "source_same_as_target": .sourceSameAsTarget
            case "invalid_merge_role_pair": .invalidMergeRolePair
            case "no_shared_identifier": .noSharedIdentifier
            case "facebook_user": .facebookUser
            case "external_lead_channel_not_allowed": .externalLeadChannelNotAllowed
            case "mailing_list": .mailingList
            case "user_to_lead": .userToLead
            case "whatsapp_data_cannot_be_merged": .whatsappDataCannotBeMerged
            case "telegram_data_cannot_be_merged": .telegramDataCannotBeMerged
            case "ms_teams_data_cannot_be_merged": .msTeamsDataCannotBeMerged
            case "source_has_telegram_data": .sourceHasTelegramData
            case "phone_data_cannot_be_merged": .phoneDataCannotBeMerged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sourceSameAsTarget: "source_same_as_target"
        case .invalidMergeRolePair: "invalid_merge_role_pair"
        case .noSharedIdentifier: "no_shared_identifier"
        case .facebookUser: "facebook_user"
        case .externalLeadChannelNotAllowed: "external_lead_channel_not_allowed"
        case .mailingList: "mailing_list"
        case .userToLead: "user_to_lead"
        case .whatsappDataCannotBeMerged: "whatsapp_data_cannot_be_merged"
        case .telegramDataCannotBeMerged: "telegram_data_cannot_be_merged"
        case .msTeamsDataCannotBeMerged: "ms_teams_data_cannot_be_merged"
        case .sourceHasTelegramData: "source_has_telegram_data"
        case .phoneDataCannotBeMerged: "phone_data_cannot_be_merged"
        case .other(let value): value
        }
    }
}

extension Intercom.MergePreviewReason {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sourceSameAsTarget
        case invalidMergeRolePair
        case noSharedIdentifier
        case facebookUser
        case externalLeadChannelNotAllowed
        case mailingList
        case userToLead
        case whatsappDataCannotBeMerged
        case telegramDataCannotBeMerged
        case msTeamsDataCannotBeMerged
        case sourceHasTelegramData
        case phoneDataCannotBeMerged
        case other(String)
    }
}
