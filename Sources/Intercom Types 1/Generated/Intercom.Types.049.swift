public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloseConversationRequest: Hashable, Sendable, JSON.Coded {
        public let messageType: Intercom.CloseConversationRequest.MessageType
        public let type: Intercom.CloseConversationRequest.TypeValue
        public var adminId: String
        public var body: String?
        public var assigneeId: String?
        public var skipNotifications: Bool?

        public init(adminId: String, body: String? = nil, assigneeId: String? = nil, skipNotifications: Bool? = nil) {
            self.adminId = adminId
            self.body = body
            self.assigneeId = assigneeId
            self.skipNotifications = skipNotifications
            self.messageType = .close
            self.type = .admin
        }

        private init(
            messageType: Intercom.CloseConversationRequest.MessageType,
            type: Intercom.CloseConversationRequest.TypeValue,
            adminId: String,
            body: String?,
            assigneeId: String?,
            skipNotifications: Bool?
        ) {
            self.messageType = messageType
            self.type = type
            self.adminId = adminId
            self.body = body
            self.assigneeId = assigneeId
            self.skipNotifications = skipNotifications
        }
    }
}

extension Intercom.CloseConversationRequest.MessageType {
    public var description: String { rawValue }
}

extension Intercom.CloseConversationRequest.TypeValue {
    public var description: String { rawValue }
}

extension Intercom.CloseConversationRequest {
    public enum MessageType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case close
    }
}

extension Intercom.CloseConversationRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case admin
    }
}
