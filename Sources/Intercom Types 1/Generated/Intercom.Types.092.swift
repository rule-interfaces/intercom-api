public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiCallResponse: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var appId: Int64?
        public var userPhoneNumber: String?
        public var status: String?
        public var intercomCallId: String?
        public var externalCallId: String?
        public var vendorInternalId: String?
        public var intercomConversationId: String?
        public var callTranscript: [JSON]?
        public var callSummary: String?
        public var intent: [JSON]?
        public var finCallDuration: String?
        public var data: Intercom.AiCallResponse.Data?
        public var language: String?

        public init(
            id: Int64? = nil,
            appId: Int64? = nil,
            userPhoneNumber: String? = nil,
            status: String? = nil,
            intercomCallId: String? = nil,
            externalCallId: String? = nil,
            vendorInternalId: String? = nil,
            intercomConversationId: String? = nil,
            callTranscript: [JSON]? = nil,
            callSummary: String? = nil,
            intent: [JSON]? = nil,
            finCallDuration: String? = nil,
            data: Intercom.AiCallResponse.Data? = nil,
            language: String? = nil
        ) {
            self.id = id
            self.appId = appId
            self.userPhoneNumber = userPhoneNumber
            self.status = status
            self.intercomCallId = intercomCallId
            self.externalCallId = externalCallId
            self.vendorInternalId = vendorInternalId
            self.intercomConversationId = intercomConversationId
            self.callTranscript = callTranscript
            self.callSummary = callSummary
            self.intent = intent
            self.finCallDuration = finCallDuration
            self.data = data
            self.language = language
        }
    }
}

extension Intercom.AiCallResponse.Data {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Intercom.AiCallResponse {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case text(String)
        case other(JSON)
    }
}
