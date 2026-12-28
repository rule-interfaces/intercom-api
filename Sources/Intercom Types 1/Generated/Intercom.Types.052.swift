public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssignConversationRequest: Hashable, Sendable, JSON.Coded {
        public let messageType: Intercom.AssignConversationRequest.MessageType
        public var type: Intercom.AssignConversationRequest.TypeValue
        public var adminId: String
        public var assigneeId: String
        public var body: String?
        public var skipReopen: Bool?
        public var skipNotifications: Bool?

        public init(type: Intercom.AssignConversationRequest.TypeValue, adminId: String, assigneeId: String, body: String? = nil, skipReopen: Bool? = nil, skipNotifications: Bool? = nil) {
            self.type = type
            self.adminId = adminId
            self.assigneeId = assigneeId
            self.body = body
            self.skipReopen = skipReopen
            self.skipNotifications = skipNotifications
            self.messageType = .assignment
        }

        private init(
            messageType: Intercom.AssignConversationRequest.MessageType,
            type: Intercom.AssignConversationRequest.TypeValue,
            adminId: String,
            assigneeId: String,
            body: String?,
            skipReopen: Bool?,
            skipNotifications: Bool?
        ) {
            self.messageType = messageType
            self.type = type
            self.adminId = adminId
            self.assigneeId = assigneeId
            self.body = body
            self.skipReopen = skipReopen
            self.skipNotifications = skipNotifications
        }
    }
}

extension Intercom.AssignConversationRequest.MessageType {
    public var description: String { rawValue }
}

extension Intercom.AssignConversationRequest.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "admin": .admin
            case "team": .team
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "admin"
        case .team: "team"
        case .other(let value): value
        }
    }
}

extension Intercom.AssignConversationRequest {
    public enum MessageType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case assignment
    }
}

extension Intercom.AssignConversationRequest {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case team
        case other(String)
    }
}
