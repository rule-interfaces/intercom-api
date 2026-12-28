public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommerceCatalogUploadPartResponse: Hashable, Sendable, JSON.Coded {
        public var importJobId: Int64?
        public var nextPartNumber: Int64?

        public init(importJobId: Int64? = nil, nextPartNumber: Int64? = nil) {
            self.importJobId = importJobId
            self.nextPartNumber = nextPartNumber
        }
    }
}
