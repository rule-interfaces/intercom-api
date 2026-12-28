public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NoteList: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var data: [Intercom.Note]?
        public var totalCount: Int64?
        public var pages: Intercom.PagesLink?

        public init(type: String? = nil, data: [Intercom.Note]? = nil, totalCount: Int64? = nil, pages: Intercom.PagesLink? = nil) {
            self.type = type
            self.data = data
            self.totalCount = totalCount
            self.pages = pages
        }
    }
}
