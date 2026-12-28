public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomObjectInstance: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var externalId: String?
        public var externalCreatedAt: Int64?
        public var externalUpdatedAt: Int64?
        public var createdAt: Int64?
        public var updatedAt: Int64?
        public var type: String?
        public var customAttributes: [String: Intercom.CustomObjectInstance.CustomAttributes]?

        public init(
            id: String,
            externalId: String? = nil,
            externalCreatedAt: Int64? = nil,
            externalUpdatedAt: Int64? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil,
            type: String? = nil,
            customAttributes: [String: Intercom.CustomObjectInstance.CustomAttributes]? = nil
        ) {
            self.id = id
            self.externalId = externalId
            self.externalCreatedAt = externalCreatedAt
            self.externalUpdatedAt = externalUpdatedAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.type = type
            self.customAttributes = customAttributes
        }
    }
}

extension Intercom.CustomObjectInstance.CustomAttributes {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Intercom.CustomObjectInstance {
    public enum CustomAttributes: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case object(JSON)
        case other(JSON)
    }
}
