public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateConversationAttributeStringRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let dataType: Intercom.CreateConversationAttributeStringRequest.DataType
        public var description: String?
        public var required: Bool?
        public var visibleToTeamIds: [String]?
        public var multiline: Bool?

        public init(name: String, description: String? = nil, required: Bool? = nil, visibleToTeamIds: [String]? = nil, multiline: Bool? = nil) {
            self.name = name
            self.description = description
            self.required = required
            self.visibleToTeamIds = visibleToTeamIds
            self.multiline = multiline
            self.dataType = .string
        }

        private init(name: String, dataType: Intercom.CreateConversationAttributeStringRequest.DataType, description: String?, required: Bool?, visibleToTeamIds: [String]?, multiline: Bool?) {
            self.name = name
            self.dataType = dataType
            self.description = description
            self.required = required
            self.visibleToTeamIds = visibleToTeamIds
            self.multiline = multiline
        }
    }
}

extension Intercom.CreateConversationAttributeStringRequest.DataType {
    public var description: String { rawValue }
}

extension Intercom.CreateConversationAttributeStringRequest {
    public enum DataType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string
    }
}
