public import JSON
public import JSON_Macros

extension Intercom {
    public enum RedactConversationRequest: Hashable, Sendable, JSON.Coded {
        indirect case redactConversationPartRequest(Intercom.RedactConversationRequest.RedactConversationPartRequest)
        indirect case redactConversationSourceRequest(Intercom.RedactConversationRequest.RedactConversationSourceRequest)
        case other(JSON)
    }
}

extension Intercom.RedactConversationRequest.RedactConversationPartRequest.TypeValue {
    public var description: String { rawValue }
}

extension Intercom.RedactConversationRequest.RedactConversationPartRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case conversationPart = "conversation_part"
    }
}

extension Intercom.RedactConversationRequest.RedactConversationSourceRequest.TypeValue {
    public var description: String { rawValue }
}

extension Intercom.RedactConversationRequest.RedactConversationSourceRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case source
    }
}

extension Intercom.RedactConversationRequest {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("conversation_part") {
                    return .redactConversationPartRequest(try Intercom.RedactConversationRequest.RedactConversationPartRequest.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("source") {
                    return .redactConversationSourceRequest(try Intercom.RedactConversationRequest.RedactConversationSourceRequest.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .redactConversationPartRequest(let value): try Intercom.RedactConversationRequest.RedactConversationPartRequest.coder.json(value)
                case .redactConversationSourceRequest(let value): try Intercom.RedactConversationRequest.RedactConversationSourceRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Intercom.RedactConversationRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedactConversationPartRequest: Hashable, Sendable, JSON.Coded {
        public let type: Intercom.RedactConversationRequest.RedactConversationPartRequest.TypeValue
        public var conversationId: String
        public var conversationPartId: String

        public init(conversationId: String, conversationPartId: String) {
            self.conversationId = conversationId
            self.conversationPartId = conversationPartId
            self.type = .conversationPart
        }

        private init(type: Intercom.RedactConversationRequest.RedactConversationPartRequest.TypeValue, conversationId: String, conversationPartId: String) {
            self.type = type
            self.conversationId = conversationId
            self.conversationPartId = conversationPartId
        }
    }
}

extension Intercom.RedactConversationRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedactConversationSourceRequest: Hashable, Sendable, JSON.Coded {
        public let type: Intercom.RedactConversationRequest.RedactConversationSourceRequest.TypeValue
        public var conversationId: String
        public var sourceId: String

        public init(conversationId: String, sourceId: String) {
            self.conversationId = conversationId
            self.sourceId = sourceId
            self.type = .source
        }

        private init(type: Intercom.RedactConversationRequest.RedactConversationSourceRequest.TypeValue, conversationId: String, sourceId: String) {
            self.type = type
            self.conversationId = conversationId
            self.sourceId = sourceId
        }
    }
}
