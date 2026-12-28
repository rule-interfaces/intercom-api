public import Coder
public import IETF_RFC_3986
public import Intercom_Types_1
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Admin: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var name: String?
        public var email: String?
        public var jobTitle: String?
        public var awayModeEnabled: Bool?
        public var awayModeReassign: Bool?
        public var awayStatusReasonId: Int64?
        public var availableChannels: [String]?
        public var hasInboxSeat: Bool?
        public var teamIds: [Int64]?
        public var avatar: Intercom.Admin.Avatar?
        public var teamPriorityLevel: Intercom.TeamPriorityLevel?
        public var role: Intercom.Admin.Role?

        public init(
            type: String? = nil,
            id: String? = nil,
            name: String? = nil,
            email: String? = nil,
            jobTitle: String? = nil,
            awayModeEnabled: Bool? = nil,
            awayModeReassign: Bool? = nil,
            awayStatusReasonId: Int64? = nil,
            availableChannels: [String]? = nil,
            hasInboxSeat: Bool? = nil,
            teamIds: [Int64]? = nil,
            avatar: Intercom.Admin.Avatar? = nil,
            teamPriorityLevel: Intercom.TeamPriorityLevel? = nil,
            role: Intercom.Admin.Role? = nil
        ) {
            self.type = type
            self.id = id
            self.name = name
            self.email = email
            self.jobTitle = jobTitle
            self.awayModeEnabled = awayModeEnabled
            self.awayModeReassign = awayModeReassign
            self.awayStatusReasonId = awayStatusReasonId
            self.availableChannels = availableChannels
            self.hasInboxSeat = hasInboxSeat
            self.teamIds = teamIds
            self.avatar = avatar
            self.teamPriorityLevel = teamPriorityLevel
            self.role = role
        }
    }
}

extension Intercom.Admin {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Avatar: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(type: String? = nil, imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.type = type
            self.imageUrl = imageUrl
        }
    }
}

extension Intercom.Admin {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Role: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var name: String?

        public init(type: String? = nil, id: String? = nil, name: String? = nil) {
            self.type = type
            self.id = id
            self.name = name
        }
    }
}
