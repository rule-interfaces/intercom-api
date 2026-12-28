public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnoozeConversationRequest: Hashable, Sendable, JSON.Coded {
        public let messageType: Intercom.SnoozeConversationRequest.MessageType
        public var adminId: String
        public var snoozedUntil: Int64

        public init(adminId: String, snoozedUntil: Int64) {
            self.adminId = adminId
            self.snoozedUntil = snoozedUntil
            self.messageType = .snoozed
        }

        private init(messageType: Intercom.SnoozeConversationRequest.MessageType, adminId: String, snoozedUntil: Int64) {
            self.messageType = messageType
            self.adminId = adminId
            self.snoozedUntil = snoozedUntil
        }
    }
}

extension Intercom.SnoozeConversationRequest.MessageType {
    public var description: String { rawValue }
}

extension Intercom.SnoozeConversationRequest {
    public enum MessageType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case snoozed
    }
}
