public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactLocation: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var country: String?
        public var region: String?
        public var city: String?
        public var countryCode: String?
        public var continentCode: String?

        public init(type: String? = nil, country: String? = nil, region: String? = nil, city: String? = nil, countryCode: String? = nil, continentCode: String? = nil) {
            self.type = type
            self.country = country
            self.region = region
            self.city = city
            self.countryCode = countryCode
            self.continentCode = continentCode
        }
    }
}
