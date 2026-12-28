public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallSummary: Hashable, Sendable, JSON.Coded {
        public var callId: String

        public init(callId: String) {
            self.callId = callId
        }
    }
}
