public import Intercom_Types_1
public import JSON

extension Intercom {
    public enum ConversationAttribute: Hashable, Sendable, JSON.Coded {
        indirect case conversationAttributeStringType(Intercom.ConversationAttributeStringType)
        indirect case conversationAttributeIntegerType(Intercom.ConversationAttributeIntegerType)
        indirect case conversationAttributeListType(Intercom.ConversationAttributeListType)
        indirect case conversationAttributeDecimalType(Intercom.ConversationAttributeDecimalType)
        indirect case conversationAttributeBooleanType(Intercom.ConversationAttributeBooleanType)
        indirect case conversationAttributeDatetimeType(Intercom.ConversationAttributeDatetimeType)
        indirect case conversationAttributeRelationshipType(Intercom.ConversationAttributeRelationshipType)
        indirect case conversationAttributeFilesType(Intercom.ConversationAttributeFilesType)
        case other(JSON)
    }
}

extension Intercom.ConversationAttribute {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["data_type"] == .string("string") { return .conversationAttributeStringType(try Intercom.ConversationAttributeStringType.coder.parse(json: json)) }
                if json.isObject && json["data_type"] == .string("integer") { return .conversationAttributeIntegerType(try Intercom.ConversationAttributeIntegerType.coder.parse(json: json)) }
                if json.isObject && json["data_type"] == .string("list") { return .conversationAttributeListType(try Intercom.ConversationAttributeListType.coder.parse(json: json)) }
                if json.isObject && json["data_type"] == .string("decimal") { return .conversationAttributeDecimalType(try Intercom.ConversationAttributeDecimalType.coder.parse(json: json)) }
                if json.isObject && json["data_type"] == .string("boolean") { return .conversationAttributeBooleanType(try Intercom.ConversationAttributeBooleanType.coder.parse(json: json)) }
                if json.isObject && json["data_type"] == .string("datetime") { return .conversationAttributeDatetimeType(try Intercom.ConversationAttributeDatetimeType.coder.parse(json: json)) }
                if json.isObject && json["data_type"] == .string("relationship") {
                    return .conversationAttributeRelationshipType(try Intercom.ConversationAttributeRelationshipType.coder.parse(json: json))
                }
                if json.isObject && json["data_type"] == .string("files") { return .conversationAttributeFilesType(try Intercom.ConversationAttributeFilesType.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .conversationAttributeStringType(let value): try Intercom.ConversationAttributeStringType.coder.json(value)
                case .conversationAttributeIntegerType(let value): try Intercom.ConversationAttributeIntegerType.coder.json(value)
                case .conversationAttributeListType(let value): try Intercom.ConversationAttributeListType.coder.json(value)
                case .conversationAttributeDecimalType(let value): try Intercom.ConversationAttributeDecimalType.coder.json(value)
                case .conversationAttributeBooleanType(let value): try Intercom.ConversationAttributeBooleanType.coder.json(value)
                case .conversationAttributeDatetimeType(let value): try Intercom.ConversationAttributeDatetimeType.coder.json(value)
                case .conversationAttributeRelationshipType(let value): try Intercom.ConversationAttributeRelationshipType.coder.json(value)
                case .conversationAttributeFilesType(let value): try Intercom.ConversationAttributeFilesType.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
