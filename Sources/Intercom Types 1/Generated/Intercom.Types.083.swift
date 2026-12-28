public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagCompanyRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var companies: [Intercom.TagCompanyRequest.Companies]

        public init(name: String, companies: [Intercom.TagCompanyRequest.Companies]) {
            self.name = name
            self.companies = companies
        }
    }
}

extension Intercom.TagCompanyRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Companies: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var companyId: String?
        public var name: String?

        public init(id: String? = nil, companyId: String? = nil, name: String? = nil) {
            self.id = id
            self.companyId = companyId
            self.name = name
        }
    }
}
