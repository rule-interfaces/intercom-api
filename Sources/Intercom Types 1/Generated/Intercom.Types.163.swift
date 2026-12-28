public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MergePreviewReassignments: Hashable, Sendable, JSON.Coded {
        public var conversations: Intercom.MergePreviewReassignments.Conversations?
        public var tickets: Intercom.MergePreviewReassignments.Tickets?
        public var phoneCalls: Intercom.MergePreviewReassignments.PhoneCalls?
        public var tags: Intercom.MergePreviewReassignments.Tags?
        public var notes: Intercom.MergePreviewReassignments.Notes?

        public init(
            conversations: Intercom.MergePreviewReassignments.Conversations? = nil,
            tickets: Intercom.MergePreviewReassignments.Tickets? = nil,
            phoneCalls: Intercom.MergePreviewReassignments.PhoneCalls? = nil,
            tags: Intercom.MergePreviewReassignments.Tags? = nil,
            notes: Intercom.MergePreviewReassignments.Notes? = nil
        ) {
            self.conversations = conversations
            self.tickets = tickets
            self.phoneCalls = phoneCalls
            self.tags = tags
            self.notes = notes
        }
    }
}

extension Intercom.MergePreviewReassignments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conversations: Hashable, Sendable, JSON.Coded {
        public var from: Int64
        public var into: Int64

        public init(from: Int64, into: Int64) {
            self.from = from
            self.into = into
        }
    }
}

extension Intercom.MergePreviewReassignments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tickets: Hashable, Sendable, JSON.Coded {
        public var from: Int64
        public var into: Int64

        public init(from: Int64, into: Int64) {
            self.from = from
            self.into = into
        }
    }
}

extension Intercom.MergePreviewReassignments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneCalls: Hashable, Sendable, JSON.Coded {
        public var from: Int64
        public var into: Int64

        public init(from: Int64, into: Int64) {
            self.from = from
            self.into = into
        }
    }
}

extension Intercom.MergePreviewReassignments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tags: Hashable, Sendable, JSON.Coded {
        public var from: Int64
        public var into: Int64

        public init(from: Int64, into: Int64) {
            self.from = from
            self.into = into
        }
    }
}

extension Intercom.MergePreviewReassignments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Notes: Hashable, Sendable, JSON.Coded {
        public var from: Int64
        public var into: Int64

        public init(from: Int64, into: Int64) {
            self.from = from
            self.into = into
        }
    }
}
