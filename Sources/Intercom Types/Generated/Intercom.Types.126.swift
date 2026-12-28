public import Intercom_Types_1
public import JSON

extension Intercom {
    public enum ContactReplyConversationRequest: Hashable, Sendable, JSON.Coded {
        indirect case contactReplyIntercomUserIdRequest(Intercom.ContactReplyIntercomUserIdRequest)
        indirect case contactReplyEmailRequest(Intercom.ContactReplyEmailRequest)
        indirect case contactReplyUserIdRequest(Intercom.ContactReplyUserIdRequest)
        case other(JSON)
    }
}

extension Intercom.ContactReplyConversationRequest {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["message_type"] == .string("comment") && json["type"] == .string("user") {
                    do throws(JSON.Error) {
                        return .contactReplyIntercomUserIdRequest(try Intercom.ContactReplyIntercomUserIdRequest.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["message_type"] == .string("comment") && json["type"] == .string("user") {
                    do throws(JSON.Error) {
                        return .contactReplyEmailRequest(try Intercom.ContactReplyEmailRequest.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["message_type"] == .string("comment") && json["type"] == .string("user") {
                    return .contactReplyUserIdRequest(try Intercom.ContactReplyUserIdRequest.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .contactReplyIntercomUserIdRequest(let value): try Intercom.ContactReplyIntercomUserIdRequest.coder.json(value)
                case .contactReplyEmailRequest(let value): try Intercom.ContactReplyEmailRequest.coder.json(value)
                case .contactReplyUserIdRequest(let value): try Intercom.ContactReplyUserIdRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
