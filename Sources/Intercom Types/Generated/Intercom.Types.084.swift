public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WhatsappMessageStatusList: Hashable, Sendable, JSON.Coded {
        public let type: Intercom.WhatsappMessageStatusList.TypeValue
        public var rulesetId: String
        public var pages: Intercom.WhatsappMessageStatusList.Pages
        public var totalCount: Int64
        public var events: [Intercom.WhatsappMessageStatusList.Events]

        public init(rulesetId: String, pages: Intercom.WhatsappMessageStatusList.Pages, totalCount: Int64, events: [Intercom.WhatsappMessageStatusList.Events]) {
            self.rulesetId = rulesetId
            self.pages = pages
            self.totalCount = totalCount
            self.events = events
            self.type = .list
        }

        private init(
            type: Intercom.WhatsappMessageStatusList.TypeValue,
            rulesetId: String,
            pages: Intercom.WhatsappMessageStatusList.Pages,
            totalCount: Int64,
            events: [Intercom.WhatsappMessageStatusList.Events]
        ) {
            self.type = type
            self.rulesetId = rulesetId
            self.pages = pages
            self.totalCount = totalCount
            self.events = events
        }
    }
}

extension Intercom.WhatsappMessageStatusList.TypeValue {
    public var description: String { rawValue }
}

extension Intercom.WhatsappMessageStatusList.Pages.TypeValue {
    public var description: String { rawValue }
}

extension Intercom.WhatsappMessageStatusList.Pages {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pages
    }
}

extension Intercom.WhatsappMessageStatusList.Pages {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Next: Hashable, Sendable, JSON.Coded {
        public var startingAfter: String?

        public init(startingAfter: String? = nil) {
            self.startingAfter = startingAfter
        }
    }
}

extension Intercom.WhatsappMessageStatusList.Events.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sent": .sent
            case "delivered": .delivered
            case "read": .read
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sent: "sent"
        case .delivered: "delivered"
        case .read: "read"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Intercom.WhatsappMessageStatusList.Events.TypeValue {
    public var description: String { rawValue }
}

extension Intercom.WhatsappMessageStatusList.Events {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sent
        case delivered
        case read
        case failed
        case other(String)
    }
}

extension Intercom.WhatsappMessageStatusList.Events {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case broadcastOutbound = "broadcast_outbound"
    }
}

extension Intercom.WhatsappMessageStatusList {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension Intercom.WhatsappMessageStatusList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pages: Hashable, Sendable, JSON.Coded {
        public let type: Intercom.WhatsappMessageStatusList.Pages.TypeValue
        public var perPage: Int64
        public var totalPages: Int64
        public var next: Intercom.WhatsappMessageStatusList.Pages.Next?

        public init(perPage: Int64, totalPages: Int64, next: Intercom.WhatsappMessageStatusList.Pages.Next? = nil) {
            self.perPage = perPage
            self.totalPages = totalPages
            self.next = next
            self.type = .pages
        }

        private init(type: Intercom.WhatsappMessageStatusList.Pages.TypeValue, perPage: Int64, totalPages: Int64, next: Intercom.WhatsappMessageStatusList.Pages.Next?) {
            self.type = type
            self.perPage = perPage
            self.totalPages = totalPages
            self.next = next
        }
    }
}

extension Intercom.WhatsappMessageStatusList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Events: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var conversationId: String
        public var status: Intercom.WhatsappMessageStatusList.Events.Status
        public let type: Intercom.WhatsappMessageStatusList.Events.TypeValue
        public var createdAt: Int64
        public var updatedAt: Int64
        public var whatsappMessageId: String
        public var templateName: String?

        public init(
            id: String,
            conversationId: String,
            status: Intercom.WhatsappMessageStatusList.Events.Status,
            createdAt: Int64,
            updatedAt: Int64,
            whatsappMessageId: String,
            templateName: String? = nil
        ) {
            self.id = id
            self.conversationId = conversationId
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.whatsappMessageId = whatsappMessageId
            self.templateName = templateName
            self.type = .broadcastOutbound
        }

        private init(
            id: String,
            conversationId: String,
            status: Intercom.WhatsappMessageStatusList.Events.Status,
            type: Intercom.WhatsappMessageStatusList.Events.TypeValue,
            createdAt: Int64,
            updatedAt: Int64,
            whatsappMessageId: String,
            templateName: String?
        ) {
            self.id = id
            self.conversationId = conversationId
            self.status = status
            self.type = type
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.whatsappMessageId = whatsappMessageId
            self.templateName = templateName
        }
    }
}
