public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SingleFilterSearchRequest: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var `operator`: String
        public var value: Intercom.SingleFilterSearchRequest.Value?

        public init(field: String, operator: String, value: Intercom.SingleFilterSearchRequest.Value? = nil) {
            self.field = field
            self.`operator` = `operator`
            self.value = value
        }
    }
}

extension Intercom.SingleFilterSearchRequest.Value.List {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Intercom.SingleFilterSearchRequest.Value {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Intercom.SingleFilterSearchRequest.Value.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .list(let value): try JSON.Array(Intercom.SingleFilterSearchRequest.Value.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Intercom.SingleFilterSearchRequest.Value {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Intercom.SingleFilterSearchRequest {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        indirect case flag(Bool)
        indirect case list([Intercom.SingleFilterSearchRequest.Value.List])
        case other(JSON)
    }
}
