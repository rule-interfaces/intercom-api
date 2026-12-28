public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactActivity: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var eventType: Intercom.ContactActivity.EventType?
        public var contactId: String?
        public var externalId: String?
        public var role: String?
        public var mergeSourceId: String?
        public var mergeTargetId: String?
        public var failureReason: String?
        public var createdAt: Int64?

        public init(
            type: String? = nil,
            id: String? = nil,
            eventType: Intercom.ContactActivity.EventType? = nil,
            contactId: String? = nil,
            externalId: String? = nil,
            role: String? = nil,
            mergeSourceId: String? = nil,
            mergeTargetId: String? = nil,
            failureReason: String? = nil,
            createdAt: Int64? = nil
        ) {
            self.type = type
            self.id = id
            self.eventType = eventType
            self.contactId = contactId
            self.externalId = externalId
            self.role = role
            self.mergeSourceId = mergeSourceId
            self.mergeTargetId = mergeTargetId
            self.failureReason = failureReason
            self.createdAt = createdAt
        }
    }
}

extension Intercom.ContactActivity.EventType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact.created": .contactCreated
            case "contact.role_updated": .contactRoleUpdated
            case "contact.deleted": .contactDeleted
            case "contact.merged": .contactMerged
            case "contact.merge_failed": .contactMergeFailed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactCreated: "contact.created"
        case .contactRoleUpdated: "contact.role_updated"
        case .contactDeleted: "contact.deleted"
        case .contactMerged: "contact.merged"
        case .contactMergeFailed: "contact.merge_failed"
        case .other(let value): value
        }
    }
}

extension Intercom.ContactActivity {
    public enum EventType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactCreated
        case contactRoleUpdated
        case contactDeleted
        case contactMerged
        case contactMergeFailed
        case other(String)
    }
}
