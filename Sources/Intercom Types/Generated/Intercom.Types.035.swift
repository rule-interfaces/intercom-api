public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MultipleFilterSearchRequest: Hashable, Sendable, JSON.Coded {
        public var `operator`: Intercom.MultipleFilterSearchRequest.Operator
        public var value: Intercom.MultipleFilterSearchRequest.Value

        public init(operator: Intercom.MultipleFilterSearchRequest.Operator, value: Intercom.MultipleFilterSearchRequest.Value) {
            self.`operator` = `operator`
            self.value = value
        }
    }
}

extension Intercom.MultipleFilterSearchRequest.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AND": .and
            case "OR": .or
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .and: "AND"
        case .or: "OR"
        case .other(let value): value
        }
    }
}

extension Intercom.MultipleFilterSearchRequest.Value {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray {
                    do throws(JSON.Error) {
                        return .singleFilterSearchRequestList(try JSON.Array(Intercom.SingleFilterSearchRequest.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .multipleFilterSearchRequestList(try JSON.Array(Intercom.MultipleFilterSearchRequest.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .singleFilterSearchRequestList(let value): try JSON.Array(Intercom.SingleFilterSearchRequest.coder).json(value)
                case .multipleFilterSearchRequestList(let value): try JSON.Array(Intercom.MultipleFilterSearchRequest.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Intercom.MultipleFilterSearchRequest {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case other(String)
    }
}

extension Intercom.MultipleFilterSearchRequest {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case singleFilterSearchRequestList([Intercom.SingleFilterSearchRequest])
        indirect case multipleFilterSearchRequestList([Intercom.MultipleFilterSearchRequest])
        case other(JSON)
    }
}
