public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallTranscriptTurn: Hashable, Sendable, JSON.Coded {
        public var startTime: Intercom.CallTranscriptTurn.StartTime?
        public var endTime: Intercom.CallTranscriptTurn.EndTime?
        public var speakerLabel: String?
        public var speaker: String?
        public var content: String?
        public var speakerType: String?
        public var speakerId: String?
        public var speakerName: String?
        public var articleSources: [Intercom.CallTranscriptTurn.ArticleSources]?
        public var triggeredGuidance: [Intercom.CallTranscriptTurn.TriggeredGuidance]?

        public init(
            startTime: Intercom.CallTranscriptTurn.StartTime? = nil,
            endTime: Intercom.CallTranscriptTurn.EndTime? = nil,
            speakerLabel: String? = nil,
            speaker: String? = nil,
            content: String? = nil,
            speakerType: String? = nil,
            speakerId: String? = nil,
            speakerName: String? = nil,
            articleSources: [Intercom.CallTranscriptTurn.ArticleSources]? = nil,
            triggeredGuidance: [Intercom.CallTranscriptTurn.TriggeredGuidance]? = nil
        ) {
            self.startTime = startTime
            self.endTime = endTime
            self.speakerLabel = speakerLabel
            self.speaker = speaker
            self.content = content
            self.speakerType = speakerType
            self.speakerId = speakerId
            self.speakerName = speakerName
            self.articleSources = articleSources
            self.triggeredGuidance = triggeredGuidance
        }
    }
}

extension Intercom.CallTranscriptTurn.StartTime {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Intercom.CallTranscriptTurn.EndTime {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Intercom.CallTranscriptTurn {
    public enum StartTime: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Intercom.CallTranscriptTurn {
    public enum EndTime: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Intercom.CallTranscriptTurn {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArticleSources: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var entityType: Int64?
        public var entityId: String?

        public init(title: String? = nil, entityType: Int64? = nil, entityId: String? = nil) {
            self.title = title
            self.entityType = entityType
            self.entityId = entityId
        }
    }
}

extension Intercom.CallTranscriptTurn {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TriggeredGuidance: Hashable, Sendable, JSON.Coded {
        public var matchType: String?
        public var ruleId: String?
        public var ruleText: String?

        public init(matchType: String? = nil, ruleId: String? = nil, ruleText: String? = nil) {
            self.matchType = matchType
            self.ruleId = ruleId
            self.ruleText = ruleText
        }
    }
}
