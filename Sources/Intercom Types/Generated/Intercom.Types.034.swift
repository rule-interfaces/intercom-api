public import Coder
public import IETF_RFC_3986
public import Intercom_Types_1
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Note: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var createdAt: Int64?
        public var contact: Intercom.Note.Contact?
        public var company: Intercom.Note.Company?
        public var author: Intercom.Note.Author?
        public var body: String?

        public init(
            type: String? = nil,
            id: String? = nil,
            createdAt: Int64? = nil,
            contact: Intercom.Note.Contact? = nil,
            company: Intercom.Note.Company? = nil,
            author: Intercom.Note.Author? = nil,
            body: String? = nil
        ) {
            self.type = type
            self.id = id
            self.createdAt = createdAt
            self.contact = contact
            self.company = company
            self.author = author
            self.body = body
        }
    }
}

extension Intercom.Note.Author {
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

extension Intercom.Note.Author {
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

extension Intercom.Note {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contact: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?

        public init(type: String? = nil, id: String? = nil) {
            self.type = type
            self.id = id
        }
    }
}

extension Intercom.Note {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Company: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?

        public init(type: String? = nil, id: String? = nil) {
            self.type = type
            self.id = id
        }
    }
}

extension Intercom.Note {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Author: Hashable, Sendable, JSON.Coded {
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
        public var avatar: Intercom.Note.Author.Avatar?
        public var teamPriorityLevel: Intercom.TeamPriorityLevel?
        public var role: Intercom.Note.Author.Role?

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
            avatar: Intercom.Note.Author.Avatar? = nil,
            teamPriorityLevel: Intercom.TeamPriorityLevel? = nil,
            role: Intercom.Note.Author.Role? = nil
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
