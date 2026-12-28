import Coder_Macros
public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomAttributes: Hashable, Sendable, JSON.Coded {
        @Named("AI Topic and Subtopic")
        public var aiTopicAndSubtopic: [Intercom.AiTopicSubtopic]?
        @Named("CX Score reasons")
        public var cxScoreReasons: [Intercom.CxScoreReason]?
        @Rest
        public var additional: [String: Intercom.CustomAttributes.Additional]

        public init(aiTopicAndSubtopic: [Intercom.AiTopicSubtopic]? = nil, cxScoreReasons: [Intercom.CxScoreReason]? = nil, additional: [String: Intercom.CustomAttributes.Additional] = [:]) {
            self.aiTopicAndSubtopic = aiTopicAndSubtopic
            self.cxScoreReasons = cxScoreReasons
            self.additional = additional
        }
    }
}

extension Intercom.CustomAttributes.Additional {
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
                if json.isString || json.isNumber { return .datetime(try Intercom.Datetime.coder.parse(json: json)) }
                if json.isObject { return .customObjectInstanceList(try Intercom.CustomObjectInstanceList.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .datetime(let value): try Intercom.Datetime.coder.json(value)
                case .customObjectInstanceList(let value): try Intercom.CustomObjectInstanceList.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Intercom.CustomAttributes {
    public enum Additional: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case datetime(Intercom.Datetime)
        indirect case customObjectInstanceList(Intercom.CustomObjectInstanceList)
        case other(JSON)
    }
}
