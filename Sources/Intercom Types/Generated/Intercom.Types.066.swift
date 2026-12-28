public import Intercom_Types_1
public import JSON

extension Intercom {
    public enum CreateConversationAttributeRequest: Hashable, Sendable, JSON.Coded {
        indirect case createConversationAttributeStringRequest(Intercom.CreateConversationAttributeStringRequest)
        indirect case createConversationAttributeIntegerRequest(Intercom.CreateConversationAttributeIntegerRequest)
        indirect case createConversationAttributeListRequest(Intercom.CreateConversationAttributeListRequest)
        indirect case createConversationAttributeDecimalRequest(Intercom.CreateConversationAttributeDecimalRequest)
        indirect case createConversationAttributeBooleanRequest(Intercom.CreateConversationAttributeBooleanRequest)
        indirect case createConversationAttributeDatetimeRequest(Intercom.CreateConversationAttributeDatetimeRequest)
        indirect case createConversationAttributeRelationshipRequest(Intercom.CreateConversationAttributeRelationshipRequest)
        indirect case createConversationAttributeFilesRequest(Intercom.CreateConversationAttributeFilesRequest)
        case other(JSON)
    }
}

extension Intercom.CreateConversationAttributeRequest {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["data_type"] == .string("list") {
                    return .createConversationAttributeListRequest(try Intercom.CreateConversationAttributeListRequest.coder.parse(json: json))
                }
                if json.isObject && json["data_type"] == .string("relationship") {
                    return .createConversationAttributeRelationshipRequest(try Intercom.CreateConversationAttributeRelationshipRequest.coder.parse(json: json))
                }
                if json.isObject && json["data_type"] == .string("string") {
                    return .createConversationAttributeStringRequest(try Intercom.CreateConversationAttributeStringRequest.coder.parse(json: json))
                }
                if json.isObject && json["data_type"] == .string("integer") {
                    return .createConversationAttributeIntegerRequest(try Intercom.CreateConversationAttributeIntegerRequest.coder.parse(json: json))
                }
                if json.isObject && json["data_type"] == .string("decimal") {
                    return .createConversationAttributeDecimalRequest(try Intercom.CreateConversationAttributeDecimalRequest.coder.parse(json: json))
                }
                if json.isObject && json["data_type"] == .string("boolean") {
                    return .createConversationAttributeBooleanRequest(try Intercom.CreateConversationAttributeBooleanRequest.coder.parse(json: json))
                }
                if json.isObject && json["data_type"] == .string("datetime") {
                    return .createConversationAttributeDatetimeRequest(try Intercom.CreateConversationAttributeDatetimeRequest.coder.parse(json: json))
                }
                if json.isObject && json["data_type"] == .string("files") {
                    return .createConversationAttributeFilesRequest(try Intercom.CreateConversationAttributeFilesRequest.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createConversationAttributeStringRequest(let value): try Intercom.CreateConversationAttributeStringRequest.coder.json(value)
                case .createConversationAttributeIntegerRequest(let value): try Intercom.CreateConversationAttributeIntegerRequest.coder.json(value)
                case .createConversationAttributeListRequest(let value): try Intercom.CreateConversationAttributeListRequest.coder.json(value)
                case .createConversationAttributeDecimalRequest(let value): try Intercom.CreateConversationAttributeDecimalRequest.coder.json(value)
                case .createConversationAttributeBooleanRequest(let value): try Intercom.CreateConversationAttributeBooleanRequest.coder.json(value)
                case .createConversationAttributeDatetimeRequest(let value): try Intercom.CreateConversationAttributeDatetimeRequest.coder.json(value)
                case .createConversationAttributeRelationshipRequest(let value): try Intercom.CreateConversationAttributeRelationshipRequest.coder.json(value)
                case .createConversationAttributeFilesRequest(let value): try Intercom.CreateConversationAttributeFilesRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
