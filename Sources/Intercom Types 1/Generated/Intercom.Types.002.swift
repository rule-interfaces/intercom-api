public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivityLogEventTypeList: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var eventTypes: [String]?

        public init(type: String? = nil, eventTypes: [String]? = nil) {
            self.type = type
            self.eventTypes = eventTypes
        }
    }
}
