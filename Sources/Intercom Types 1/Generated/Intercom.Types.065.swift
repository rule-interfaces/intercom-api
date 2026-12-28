public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommerceCatalogUploadResponse: Hashable, Sendable, JSON.Coded {
        public var importJobId: Int64?
        public var status: String?
        public var message: String?

        public init(importJobId: Int64? = nil, status: String? = nil, message: String? = nil) {
            self.importJobId = importJobId
            self.status = status
            self.message = message
        }
    }
}
