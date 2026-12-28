public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateConversationAttributeIntegerRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let dataType: Intercom.CreateConversationAttributeIntegerRequest.DataType
        public var description: String?
        public var required: Bool?
        public var visibleToTeamIds: [String]?

        public init(name: String, description: String? = nil, required: Bool? = nil, visibleToTeamIds: [String]? = nil) {
            self.name = name
            self.description = description
            self.required = required
            self.visibleToTeamIds = visibleToTeamIds
            self.dataType = .integer
        }

        private init(name: String, dataType: Intercom.CreateConversationAttributeIntegerRequest.DataType, description: String?, required: Bool?, visibleToTeamIds: [String]?) {
            self.name = name
            self.dataType = dataType
            self.description = description
            self.required = required
            self.visibleToTeamIds = visibleToTeamIds
        }
    }
}

extension Intercom.CreateConversationAttributeIntegerRequest.DataType {
    public var description: String { rawValue }
}

extension Intercom.CreateConversationAttributeIntegerRequest {
    public enum DataType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integer
    }
}
