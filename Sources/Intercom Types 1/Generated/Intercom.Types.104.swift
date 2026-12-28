public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedContact: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var externalId: String?
        public var email: String?
        public var role: Intercom.DeletedContact.Role?
        public var status: Intercom.DeletedContact.Status?
        public var mergedIntoId: String?
        public var updatedAt: Int64?

        public init(
            type: String? = nil,
            id: String? = nil,
            externalId: String? = nil,
            email: String? = nil,
            role: Intercom.DeletedContact.Role? = nil,
            status: Intercom.DeletedContact.Status? = nil,
            mergedIntoId: String? = nil,
            updatedAt: Int64? = nil
        ) {
            self.type = type
            self.id = id
            self.externalId = externalId
            self.email = email
            self.role = role
            self.status = status
            self.mergedIntoId = mergedIntoId
            self.updatedAt = updatedAt
        }
    }
}

extension Intercom.DeletedContact.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "lead": .lead
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .lead: "lead"
        case .other(let value): value
        }
    }
}

extension Intercom.DeletedContact.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "archived": .archived
            case "blocked": .blocked
            case "merged": .merged
            case "pending_deletion": .pendingDeletion
            case "permanently_deleted": .permanentlyDeleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .archived: "archived"
        case .blocked: "blocked"
        case .merged: "merged"
        case .pendingDeletion: "pending_deletion"
        case .permanentlyDeleted: "permanently_deleted"
        case .other(let value): value
        }
    }
}

extension Intercom.DeletedContact {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case lead
        case other(String)
    }
}

extension Intercom.DeletedContact {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case archived
        case blocked
        case merged
        case pendingDeletion
        case permanentlyDeleted
        case other(String)
    }
}
