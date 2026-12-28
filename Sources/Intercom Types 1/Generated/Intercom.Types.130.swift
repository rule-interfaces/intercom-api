public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateConversationAttributeFilesRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let dataType: Intercom.CreateConversationAttributeFilesRequest.DataType
        public var description: String?
        public var required: Bool?
        public var visibleToTeamIds: [String]?

        public init(name: String, description: String? = nil, required: Bool? = nil, visibleToTeamIds: [String]? = nil) {
            self.name = name
            self.description = description
            self.required = required
            self.visibleToTeamIds = visibleToTeamIds
            self.dataType = .files
        }

        private init(name: String, dataType: Intercom.CreateConversationAttributeFilesRequest.DataType, description: String?, required: Bool?, visibleToTeamIds: [String]?) {
            self.name = name
            self.dataType = dataType
            self.description = description
            self.required = required
            self.visibleToTeamIds = visibleToTeamIds
        }
    }
}

extension Intercom.CreateConversationAttributeFilesRequest.DataType {
    public var description: String { rawValue }
}

extension Intercom.CreateConversationAttributeFilesRequest {
    public enum DataType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}
