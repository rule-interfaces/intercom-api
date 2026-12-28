public import Intercom_Types_1
public import JSON

extension Intercom {
    public enum ReplyConversationRequest: Hashable, Sendable, JSON.Coded {
        indirect case contactReplyConversationRequest(Intercom.ContactReplyConversationRequest)
        indirect case adminReplyConversationRequest(Intercom.AdminReplyConversationRequest)
        indirect case botReplyConversationRequest(Intercom.BotReplyConversationRequest)
        case other(JSON)
    }
}

extension Intercom.ReplyConversationRequest {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("admin") { return .adminReplyConversationRequest(try Intercom.AdminReplyConversationRequest.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("bot") { return .botReplyConversationRequest(try Intercom.BotReplyConversationRequest.coder.parse(json: json)) }
                if json.isObject { return .contactReplyConversationRequest(try Intercom.ContactReplyConversationRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .contactReplyConversationRequest(let value): try Intercom.ContactReplyConversationRequest.coder.json(value)
                case .adminReplyConversationRequest(let value): try Intercom.AdminReplyConversationRequest.coder.json(value)
                case .botReplyConversationRequest(let value): try Intercom.BotReplyConversationRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
