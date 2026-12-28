public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Company: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String?
        public var name: String?
        public var appId: String?
        public var plan: Intercom.Company.Plan?
        public var companyId: String?
        public var remoteCreatedAt: Int64?
        public var createdAt: Int64?
        public var updatedAt: Int64?
        public var lastRequestAt: Int64?
        public var size: Int64?
        public var website: String?
        public var industry: String?
        public var monthlySpend: Int64?
        public var sessionCount: Int64?
        public var userCount: Int64?
        public var customAttributes: [String: Intercom.Company.CustomAttributes]?
        public var tags: Intercom.Company.Tags?
        public var segments: Intercom.Company.Segments?
        public var notes: Intercom.Company.Notes?

        public init(
            id: String,
            type: String? = nil,
            name: String? = nil,
            appId: String? = nil,
            plan: Intercom.Company.Plan? = nil,
            companyId: String? = nil,
            remoteCreatedAt: Int64? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil,
            lastRequestAt: Int64? = nil,
            size: Int64? = nil,
            website: String? = nil,
            industry: String? = nil,
            monthlySpend: Int64? = nil,
            sessionCount: Int64? = nil,
            userCount: Int64? = nil,
            customAttributes: [String: Intercom.Company.CustomAttributes]? = nil,
            tags: Intercom.Company.Tags? = nil,
            segments: Intercom.Company.Segments? = nil,
            notes: Intercom.Company.Notes? = nil
        ) {
            self.id = id
            self.type = type
            self.name = name
            self.appId = appId
            self.plan = plan
            self.companyId = companyId
            self.remoteCreatedAt = remoteCreatedAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.lastRequestAt = lastRequestAt
            self.size = size
            self.website = website
            self.industry = industry
            self.monthlySpend = monthlySpend
            self.sessionCount = sessionCount
            self.userCount = userCount
            self.customAttributes = customAttributes
            self.tags = tags
            self.segments = segments
            self.notes = notes
        }
    }
}

extension Intercom.Company.CustomAttributes {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Intercom.Company {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Plan: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var name: String?

        public init(type: String? = nil, id: String? = nil, name: String? = nil) {
            self.type = type
            self.id = id
            self.name = name
        }
    }
}

extension Intercom.Company {
    public enum CustomAttributes: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Intercom.Company {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tags: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var tags: [Intercom.TagBasic]?

        public init(type: String? = nil, tags: [Intercom.TagBasic]? = nil) {
            self.type = type
            self.tags = tags
        }
    }
}

extension Intercom.Company {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Segments: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var segments: [Intercom.Segment]?

        public init(type: String? = nil, segments: [Intercom.Segment]? = nil) {
            self.type = type
            self.segments = segments
        }
    }
}

extension Intercom.Company {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Notes: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var data: [Intercom.CompanyNote]?
        public var url: String?
        public var totalCount: Int64?
        public var hasMore: Bool?

        public init(type: String? = nil, data: [Intercom.CompanyNote]? = nil, url: String? = nil, totalCount: Int64? = nil, hasMore: Bool? = nil) {
            self.type = type
            self.data = data
            self.url = url
            self.totalCount = totalCount
            self.hasMore = hasMore
        }
    }
}
