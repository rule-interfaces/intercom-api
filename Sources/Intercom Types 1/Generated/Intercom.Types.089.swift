public import Coder
public import Email
import Email_JSON
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Visitor: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var userId: String?
        public var anonymous: Bool?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var phone: String?
        public var name: String?
        public var pseudonym: String?
        public var avatar: Intercom.Visitor.Avatar?
        public var appId: String?
        public var companies: Intercom.Visitor.Companies?
        public var locationData: Intercom.Visitor.LocationData?
        public var lastRequestAt: Int64?
        public var createdAt: Int64?
        public var remoteCreatedAt: Int64?
        public var signedUpAt: Int64?
        public var updatedAt: Int64?
        public var sessionCount: Int64?
        public var socialProfiles: Intercom.Visitor.SocialProfiles?
        public var ownerId: String?
        public var unsubscribedFromEmails: Bool?
        public var markedEmailAsSpam: Bool?
        public var hasHardBounced: Bool?
        public var tags: Intercom.Visitor.Tags?
        public var segments: Intercom.Visitor.Segments?
        public var customAttributes: [String: Intercom.Visitor.CustomAttributes]?
        public var referrer: String?
        public var utmCampaign: String?
        public var utmContent: String?
        public var utmMedium: String?
        public var utmSource: String?
        public var utmTerm: String?
        public var doNotTrack: Bool?

        @inline(never)
        public init(
            type: String? = nil,
            id: String? = nil,
            userId: String? = nil,
            anonymous: Bool? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            phone: String? = nil,
            name: String? = nil,
            pseudonym: String? = nil,
            avatar: Intercom.Visitor.Avatar? = nil,
            appId: String? = nil,
            companies: Intercom.Visitor.Companies? = nil,
            locationData: Intercom.Visitor.LocationData? = nil,
            lastRequestAt: Int64? = nil,
            createdAt: Int64? = nil,
            remoteCreatedAt: Int64? = nil,
            signedUpAt: Int64? = nil,
            updatedAt: Int64? = nil,
            sessionCount: Int64? = nil,
            socialProfiles: Intercom.Visitor.SocialProfiles? = nil,
            ownerId: String? = nil,
            unsubscribedFromEmails: Bool? = nil,
            markedEmailAsSpam: Bool? = nil,
            hasHardBounced: Bool? = nil,
            tags: Intercom.Visitor.Tags? = nil,
            segments: Intercom.Visitor.Segments? = nil,
            customAttributes: [String: Intercom.Visitor.CustomAttributes]? = nil,
            referrer: String? = nil,
            utmCampaign: String? = nil,
            utmContent: String? = nil,
            utmMedium: String? = nil,
            utmSource: String? = nil,
            utmTerm: String? = nil,
            doNotTrack: Bool? = nil
        ) {
            self.type = type
            self.id = id
            self.userId = userId
            self.anonymous = anonymous
            self.email = email
            self.phone = phone
            self.name = name
            self.pseudonym = pseudonym
            self.avatar = avatar
            self.appId = appId
            self.companies = companies
            self.locationData = locationData
            self.lastRequestAt = lastRequestAt
            self.createdAt = createdAt
            self.remoteCreatedAt = remoteCreatedAt
            self.signedUpAt = signedUpAt
            self.updatedAt = updatedAt
            self.sessionCount = sessionCount
            self.socialProfiles = socialProfiles
            self.ownerId = ownerId
            self.unsubscribedFromEmails = unsubscribedFromEmails
            self.markedEmailAsSpam = markedEmailAsSpam
            self.hasHardBounced = hasHardBounced
            self.tags = tags
            self.segments = segments
            self.customAttributes = customAttributes
            self.referrer = referrer
            self.utmCampaign = utmCampaign
            self.utmContent = utmContent
            self.utmMedium = utmMedium
            self.utmSource = utmSource
            self.utmTerm = utmTerm
            self.doNotTrack = doNotTrack
        }
    }
}

extension Intercom.Visitor.Companies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompaniesValue: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var companyId: String?
        public var id: String?
        public var name: String?

        public init(type: String? = nil, companyId: String? = nil, id: String? = nil, name: String? = nil) {
            self.type = type
            self.companyId = companyId
            self.id = id
            self.name = name
        }
    }
}

extension Intercom.Visitor.Tags {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagsValue: Hashable, Sendable, JSON.Coded {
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

extension Intercom.Visitor.Segments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SegmentsValue: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?

        public init(type: String? = nil, id: String? = nil) {
            self.type = type
            self.id = id
        }
    }
}

extension Intercom.Visitor.CustomAttributes {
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

extension Intercom.Visitor {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Avatar: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(type: String? = nil, imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.type = type
            self.imageUrl = imageUrl
        }
    }
}

extension Intercom.Visitor {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Companies: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var companies: [Intercom.Visitor.Companies.CompaniesValue]?

        public init(type: String? = nil, companies: [Intercom.Visitor.Companies.CompaniesValue]? = nil) {
            self.type = type
            self.companies = companies
        }
    }
}

extension Intercom.Visitor {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocationData: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var cityName: String?
        public var continentCode: String?
        public var countryCode: String?
        public var countryName: String?
        public var postalCode: String?
        public var regionName: String?
        public var timezone: String?

        public init(
            type: String? = nil,
            cityName: String? = nil,
            continentCode: String? = nil,
            countryCode: String? = nil,
            countryName: String? = nil,
            postalCode: String? = nil,
            regionName: String? = nil,
            timezone: String? = nil
        ) {
            self.type = type
            self.cityName = cityName
            self.continentCode = continentCode
            self.countryCode = countryCode
            self.countryName = countryName
            self.postalCode = postalCode
            self.regionName = regionName
            self.timezone = timezone
        }
    }
}

extension Intercom.Visitor {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SocialProfiles: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var socialProfiles: [String]?

        public init(type: String? = nil, socialProfiles: [String]? = nil) {
            self.type = type
            self.socialProfiles = socialProfiles
        }
    }
}

extension Intercom.Visitor {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tags: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var tags: [Intercom.Visitor.Tags.TagsValue]?

        public init(type: String? = nil, tags: [Intercom.Visitor.Tags.TagsValue]? = nil) {
            self.type = type
            self.tags = tags
        }
    }
}

extension Intercom.Visitor {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Segments: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var segments: [Intercom.Visitor.Segments.SegmentsValue]?

        public init(type: String? = nil, segments: [Intercom.Visitor.Segments.SegmentsValue]? = nil) {
            self.type = type
            self.segments = segments
        }
    }
}

extension Intercom.Visitor {
    public enum CustomAttributes: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}
