public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PartAttachment: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var name: String?
        public var url: String?
        public var contentType: String?
        public var filesize: Int64?
        public var width: Int64?
        public var height: Int64?

        public init(type: String? = nil, name: String? = nil, url: String? = nil, contentType: String? = nil, filesize: Int64? = nil, width: Int64? = nil, height: Int64? = nil) {
            self.type = type
            self.name = name
            self.url = url
            self.contentType = contentType
            self.filesize = filesize
            self.width = width
            self.height = height
        }
    }
}
