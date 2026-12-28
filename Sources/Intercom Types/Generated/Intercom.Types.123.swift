public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateConversationAttributeListRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let dataType: Intercom.CreateConversationAttributeListRequest.DataType
        public var options: [Intercom.CreateConversationAttributeOptionRequest]
        public var description: String?
        public var required: Bool?
        public var visibleToTeamIds: [String]?

        public init(name: String, options: [Intercom.CreateConversationAttributeOptionRequest], description: String? = nil, required: Bool? = nil, visibleToTeamIds: [String]? = nil) {
            self.name = name
            self.options = options
            self.description = description
            self.required = required
            self.visibleToTeamIds = visibleToTeamIds
            self.dataType = .list
        }

        private init(
            name: String,
            dataType: Intercom.CreateConversationAttributeListRequest.DataType,
            options: [Intercom.CreateConversationAttributeOptionRequest],
            description: String?,
            required: Bool?,
            visibleToTeamIds: [String]?
        ) {
            self.name = name
            self.dataType = dataType
            self.options = options
            self.description = description
            self.required = required
            self.visibleToTeamIds = visibleToTeamIds
        }
    }
}

extension Intercom.CreateConversationAttributeListRequest.DataType {
    public var description: String { rawValue }
}

extension Intercom.CreateConversationAttributeListRequest {
    public enum DataType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
