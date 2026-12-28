public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Banner: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var viewId: String?
        public var title: String?
        public var body: String?
        public var style: String?
        public var position: String?
        public var showDismissButton: Bool?
        public var action: Intercom.Banner.Action?
        public var clientTargeting: [JSON]?
        public var createdAt: Int64?

        public init(
            type: String? = nil,
            id: String? = nil,
            viewId: String? = nil,
            title: String? = nil,
            body: String? = nil,
            style: String? = nil,
            position: String? = nil,
            showDismissButton: Bool? = nil,
            action: Intercom.Banner.Action? = nil,
            clientTargeting: [JSON]? = nil,
            createdAt: Int64? = nil
        ) {
            self.type = type
            self.id = id
            self.viewId = viewId
            self.title = title
            self.body = body
            self.style = style
            self.position = position
            self.showDismissButton = showDismissButton
            self.action = action
            self.clientTargeting = clientTargeting
            self.createdAt = createdAt
        }
    }
}

extension Intercom.Banner.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReactionSet: Hashable, Sendable, JSON.Coded {
        public var index: Int64?
        public var unicodeEmoticon: String?

        public init(index: Int64? = nil, unicodeEmoticon: String? = nil) {
            self.index = index
            self.unicodeEmoticon = unicodeEmoticon
        }
    }
}

extension Intercom.Banner {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var label: String?
        public var target: String?
        public var reactionSet: [Intercom.Banner.Action.ReactionSet]?
        public var tourId: String?
        public var tourUrl: String?

        public init(type: String? = nil, label: String? = nil, target: String? = nil, reactionSet: [Intercom.Banner.Action.ReactionSet]? = nil, tourId: String? = nil, tourUrl: String? = nil) {
            self.type = type
            self.label = label
            self.target = target
            self.reactionSet = reactionSet
            self.tourId = tourId
            self.tourUrl = tourUrl
        }
    }
}
