public import Coder
public import IETF_RFC_3986
public import Intercom_Types_1
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NewsItem: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var type: String?
        public var id: String?
        public var workspaceId: String?
        public var body: String?
        public var senderId: Int64?
        public var state: Intercom.NewsItem.State?
        public var newsfeedAssignments: [Intercom.NewsfeedAssignment]?
        public var labels: [String]?
        public var coverImageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var reactions: [String]?
        public var deliverSilently: Bool?
        public var createdAt: Int64?
        public var updatedAt: Int64?
        public var publishedAt: Int64?

        public init(
            title: String,
            type: String? = nil,
            id: String? = nil,
            workspaceId: String? = nil,
            body: String? = nil,
            senderId: Int64? = nil,
            state: Intercom.NewsItem.State? = nil,
            newsfeedAssignments: [Intercom.NewsfeedAssignment]? = nil,
            labels: [String]? = nil,
            coverImageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            reactions: [String]? = nil,
            deliverSilently: Bool? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil,
            publishedAt: Int64? = nil
        ) {
            self.title = title
            self.type = type
            self.id = id
            self.workspaceId = workspaceId
            self.body = body
            self.senderId = senderId
            self.state = state
            self.newsfeedAssignments = newsfeedAssignments
            self.labels = labels
            self.coverImageUrl = coverImageUrl
            self.reactions = reactions
            self.deliverSilently = deliverSilently
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.publishedAt = publishedAt
        }
    }
}

extension Intercom.NewsItem.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "live": .live
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .live: "live"
        case .other(let value): value
        }
    }
}

extension Intercom.NewsItem {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case live
        case other(String)
    }
}
