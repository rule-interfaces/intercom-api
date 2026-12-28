public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataEventList: Hashable, Sendable, JSON.Coded {
        public var events: [Intercom.DataEvent]
        public var pages: Intercom.DataEventList.Pages
        public var type: String?

        public init(events: [Intercom.DataEvent], pages: Intercom.DataEventList.Pages, type: String? = nil) {
            self.events = events
            self.pages = pages
            self.type = type
        }
    }
}

extension Intercom.DataEventList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pages: Hashable, Sendable, JSON.Coded {
        public var next: String?
        public var since: String?

        public init(next: String? = nil, since: String? = nil) {
            self.next = next
            self.since = since
        }
    }
}
