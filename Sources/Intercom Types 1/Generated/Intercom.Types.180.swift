public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandalonePlatformHandoff: Hashable, Sendable, JSON.Coded {
        public var handoff: Intercom.StandalonePlatformHandoff.Handoff

        public init(handoff: Intercom.StandalonePlatformHandoff.Handoff) {
            self.handoff = handoff
        }
    }
}

extension Intercom.StandalonePlatformHandoff.Handoff {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var caseId: String?
        public var caseNumber: String?

        public init(caseId: String? = nil, caseNumber: String? = nil) {
            self.caseId = caseId
            self.caseNumber = caseNumber
        }
    }
}

extension Intercom.StandalonePlatformHandoff {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Handoff: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var success: Bool?
        public var data: Intercom.StandalonePlatformHandoff.Handoff.Data?

        public init(type: String? = nil, success: Bool? = nil, data: Intercom.StandalonePlatformHandoff.Handoff.Data? = nil) {
            self.type = type
            self.success = success
            self.data = data
        }
    }
}
