public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UntagCompanyRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var companies: [Intercom.UntagCompanyRequest.Companies]

        public init(name: String, companies: [Intercom.UntagCompanyRequest.Companies]) {
            self.name = name
            self.companies = companies
        }
    }
}

extension Intercom.UntagCompanyRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Companies: Hashable, Sendable, JSON.Coded {
        public var untag: Bool
        public var id: String?
        public var companyId: String?
        public var name: String?

        public init(untag: Bool, id: String? = nil, companyId: String? = nil, name: String? = nil) {
            self.untag = untag
            self.id = id
            self.companyId = companyId
            self.name = name
        }
    }
}
