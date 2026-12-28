public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationStreamToken: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var expiresAt: Int64?
        public var stream: Intercom.ConversationStreamToken.Stream?
        public var links: Intercom.ConversationStreamToken.Links?

        public init(type: String? = nil, expiresAt: Int64? = nil, stream: Intercom.ConversationStreamToken.Stream? = nil, links: Intercom.ConversationStreamToken.Links? = nil) {
            self.type = type
            self.expiresAt = expiresAt
            self.stream = stream
            self.links = links
        }
    }
}

extension Intercom.ConversationStreamToken.Links {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfValue: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: String?

        public init(href: String? = nil, method: String? = nil) {
            self.href = href
            self.method = method
        }
    }
}

extension Intercom.ConversationStreamToken.Links {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Revoke: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var method: String?

        public init(href: String? = nil, method: String? = nil) {
            self.href = href
            self.method = method
        }
    }
}

extension Intercom.ConversationStreamToken {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stream: Hashable, Sendable, JSON.Coded {
        public var provider: String?
        public var url: String?
        public var channel: String?
        public var token: String?

        public init(provider: String? = nil, url: String? = nil, channel: String? = nil, token: String? = nil) {
            self.provider = provider
            self.url = url
            self.channel = channel
            self.token = token
        }
    }
}

extension Intercom.ConversationStreamToken {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Intercom.ConversationStreamToken.Links.SelfValue?
        public var revoke: Intercom.ConversationStreamToken.Links.Revoke?

        public init(self _self: Intercom.ConversationStreamToken.Links.SelfValue? = nil, revoke: Intercom.ConversationStreamToken.Links.Revoke? = nil) {
            self.`self` = _self
            self.revoke = revoke
        }
    }
}
