public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenConversationRequest: Hashable, Sendable, JSON.Coded {
        public let messageType: Intercom.OpenConversationRequest.MessageType
        public var adminId: String
        public var assigneeId: String?
        public var skipNotifications: Bool?

        public init(adminId: String, assigneeId: String? = nil, skipNotifications: Bool? = nil) {
            self.adminId = adminId
            self.assigneeId = assigneeId
            self.skipNotifications = skipNotifications
            self.messageType = .open
        }

        private init(messageType: Intercom.OpenConversationRequest.MessageType, adminId: String, assigneeId: String?, skipNotifications: Bool?) {
            self.messageType = messageType
            self.adminId = adminId
            self.assigneeId = assigneeId
            self.skipNotifications = skipNotifications
        }
    }
}

extension Intercom.OpenConversationRequest.MessageType {
    public var description: String { rawValue }
}

extension Intercom.OpenConversationRequest {
    public enum MessageType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case open
    }
}
