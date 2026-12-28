public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataEvent: Hashable, Sendable, JSON.Coded {
        public var eventName: String
        public var createdAt: Int64
        public var type: String?
        public var userId: String?
        public var id: String?
        public var intercomUserId: String?
        public var email: String?
        public var metadata: [String: Intercom.DataEvent.Metadata]?

        public init(
            eventName: String,
            createdAt: Int64,
            type: String? = nil,
            userId: String? = nil,
            id: String? = nil,
            intercomUserId: String? = nil,
            email: String? = nil,
            metadata: [String: Intercom.DataEvent.Metadata]? = nil
        ) {
            self.eventName = eventName
            self.createdAt = createdAt
            self.type = type
            self.userId = userId
            self.id = id
            self.intercomUserId = intercomUserId
            self.email = email
            self.metadata = metadata
        }
    }
}

extension Intercom.DataEvent.Metadata {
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

extension Intercom.DataEvent {
    public enum Metadata: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case object(JSON)
        case other(JSON)
    }
}
