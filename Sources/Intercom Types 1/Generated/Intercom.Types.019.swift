public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HelpCenter: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var workspaceId: String?
        public var createdAt: Int64?
        public var updatedAt: Int64?
        public var identifier: String?
        public var websiteTurnedOn: Bool?
        public var displayName: String?
        public var url: String?
        public var customDomain: String?
        public var `default`: Bool?
        public var locales: [String]?

        public init(
            id: String? = nil,
            workspaceId: String? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil,
            identifier: String? = nil,
            websiteTurnedOn: Bool? = nil,
            displayName: String? = nil,
            url: String? = nil,
            customDomain: String? = nil,
            default: Bool? = nil,
            locales: [String]? = nil
        ) {
            self.id = id
            self.workspaceId = workspaceId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.identifier = identifier
            self.websiteTurnedOn = websiteTurnedOn
            self.displayName = displayName
            self.url = url
            self.customDomain = customDomain
            self.`default` = `default`
            self.locales = locales
        }
    }
}
