public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TicketTypeAttribute: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var workspaceId: String?
        public var name: String?
        public var description: String?
        public var dataType: String?
        public var inputOptions: JSON?
        public var order: Int64?
        public var requiredToCreate: Bool?
        public var requiredToCreateForContacts: Bool?
        public var visibleOnCreate: Bool?
        public var visibleToContacts: Bool?
        public var `default`: Bool?
        public var ticketTypeId: Int64?
        public var archived: Bool?
        public var createdAt: Int64?
        public var updatedAt: Int64?

        public init(
            type: String? = nil,
            id: String? = nil,
            workspaceId: String? = nil,
            name: String? = nil,
            description: String? = nil,
            dataType: String? = nil,
            inputOptions: JSON? = nil,
            order: Int64? = nil,
            requiredToCreate: Bool? = nil,
            requiredToCreateForContacts: Bool? = nil,
            visibleOnCreate: Bool? = nil,
            visibleToContacts: Bool? = nil,
            default: Bool? = nil,
            ticketTypeId: Int64? = nil,
            archived: Bool? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil
        ) {
            self.type = type
            self.id = id
            self.workspaceId = workspaceId
            self.name = name
            self.description = description
            self.dataType = dataType
            self.inputOptions = inputOptions
            self.order = order
            self.requiredToCreate = requiredToCreate
            self.requiredToCreateForContacts = requiredToCreateForContacts
            self.visibleOnCreate = visibleOnCreate
            self.visibleToContacts = visibleToContacts
            self.`default` = `default`
            self.ticketTypeId = ticketTypeId
            self.archived = archived
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
