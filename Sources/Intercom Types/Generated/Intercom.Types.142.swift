public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TicketPart: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var partType: String?
        public var body: String?
        public var previousTicketState: Intercom.TicketPart.PreviousTicketState?
        public var ticketState: Intercom.TicketPart.TicketState?
        public var createdAt: Int64?
        public var updatedAt: Int64?
        public var assignedTo: Intercom.Reference?
        public var adminAssigneeId: Int64?
        public var teamAssigneeId: Int64?
        public var author: Intercom.TicketPartAuthor?
        public var attachments: [Intercom.PartAttachment]?
        public var externalId: String?
        public var redacted: Bool?
        public var appPackageCode: String?
        public var translations: Intercom.TicketPart.Translations?
        public var updatedAttributeData: Intercom.TicketPart.UpdatedAttributeData?

        public init(
            type: String? = nil,
            id: String? = nil,
            partType: String? = nil,
            body: String? = nil,
            previousTicketState: Intercom.TicketPart.PreviousTicketState? = nil,
            ticketState: Intercom.TicketPart.TicketState? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil,
            assignedTo: Intercom.Reference? = nil,
            adminAssigneeId: Int64? = nil,
            teamAssigneeId: Int64? = nil,
            author: Intercom.TicketPartAuthor? = nil,
            attachments: [Intercom.PartAttachment]? = nil,
            externalId: String? = nil,
            redacted: Bool? = nil,
            appPackageCode: String? = nil,
            translations: Intercom.TicketPart.Translations? = nil,
            updatedAttributeData: Intercom.TicketPart.UpdatedAttributeData? = nil
        ) {
            self.type = type
            self.id = id
            self.partType = partType
            self.body = body
            self.previousTicketState = previousTicketState
            self.ticketState = ticketState
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.assignedTo = assignedTo
            self.adminAssigneeId = adminAssigneeId
            self.teamAssigneeId = teamAssigneeId
            self.author = author
            self.attachments = attachments
            self.externalId = externalId
            self.redacted = redacted
            self.appPackageCode = appPackageCode
            self.translations = translations
            self.updatedAttributeData = updatedAttributeData
        }
    }
}

extension Intercom.TicketPart.PreviousTicketState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "submitted": .submitted
            case "in_progress": .inProgress
            case "waiting_on_customer": .waitingOnCustomer
            case "resolved": .resolved
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .submitted: "submitted"
        case .inProgress: "in_progress"
        case .waitingOnCustomer: "waiting_on_customer"
        case .resolved: "resolved"
        case .other(let value): value
        }
    }
}

extension Intercom.TicketPart.TicketState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "submitted": .submitted
            case "in_progress": .inProgress
            case "waiting_on_customer": .waitingOnCustomer
            case "resolved": .resolved
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .submitted: "submitted"
        case .inProgress: "in_progress"
        case .waitingOnCustomer: "waiting_on_customer"
        case .resolved: "resolved"
        case .other(let value): value
        }
    }
}

extension Intercom.TicketPart.UpdatedAttributeData.Attribute.TypeValue {
    public var description: String { rawValue }
}

extension Intercom.TicketPart.UpdatedAttributeData.Attribute {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case attribute
    }
}

extension Intercom.TicketPart.UpdatedAttributeData.Value.TypeValue {
    public var description: String { rawValue }
}

extension Intercom.TicketPart.UpdatedAttributeData.Value.Id {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Int64.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(Int64.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Intercom.TicketPart.UpdatedAttributeData.Value.Label {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Intercom.TicketPart.UpdatedAttributeData.Value {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case value
    }
}

extension Intercom.TicketPart.UpdatedAttributeData.Value {
    public enum Id: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Int64])
        case other(JSON)
    }
}

extension Intercom.TicketPart.UpdatedAttributeData.Value {
    public enum Label: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension Intercom.TicketPart.UpdatedAttributeData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attribute: Hashable, Sendable, JSON.Coded {
        public let type: Intercom.TicketPart.UpdatedAttributeData.Attribute.TypeValue
        public var id: String
        public var label: String

        public init(id: String, label: String) {
            self.id = id
            self.label = label
            self.type = .attribute
        }

        private init(type: Intercom.TicketPart.UpdatedAttributeData.Attribute.TypeValue, id: String, label: String) {
            self.type = type
            self.id = id
            self.label = label
        }
    }
}

extension Intercom.TicketPart.UpdatedAttributeData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value: Hashable, Sendable, JSON.Coded {
        public let type: Intercom.TicketPart.UpdatedAttributeData.Value.TypeValue
        public var id: Intercom.TicketPart.UpdatedAttributeData.Value.Id
        public var label: Intercom.TicketPart.UpdatedAttributeData.Value.Label

        public init(id: Intercom.TicketPart.UpdatedAttributeData.Value.Id, label: Intercom.TicketPart.UpdatedAttributeData.Value.Label) {
            self.id = id
            self.label = label
            self.type = .value
        }

        private init(
            type: Intercom.TicketPart.UpdatedAttributeData.Value.TypeValue,
            id: Intercom.TicketPart.UpdatedAttributeData.Value.Id,
            label: Intercom.TicketPart.UpdatedAttributeData.Value.Label
        ) {
            self.type = type
            self.id = id
            self.label = label
        }
    }
}

extension Intercom.TicketPart {
    public enum PreviousTicketState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case submitted
        case inProgress
        case waitingOnCustomer
        case resolved
        case other(String)
    }
}

extension Intercom.TicketPart {
    public enum TicketState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case submitted
        case inProgress
        case waitingOnCustomer
        case resolved
        case other(String)
    }
}

extension Intercom.TicketPart {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Translations: Hashable, Sendable, JSON.Coded {
        public var original: String?
        @Rest
        public var additional: [String: String]

        public init(original: String? = nil, additional: [String: String] = [:]) {
            self.original = original
            self.additional = additional
        }
    }
}

extension Intercom.TicketPart {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdatedAttributeData: Hashable, Sendable, JSON.Coded {
        public var attribute: Intercom.TicketPart.UpdatedAttributeData.Attribute
        public var value: Intercom.TicketPart.UpdatedAttributeData.Value

        public init(attribute: Intercom.TicketPart.UpdatedAttributeData.Attribute, value: Intercom.TicketPart.UpdatedAttributeData.Value) {
            self.attribute = attribute
            self.value = value
        }
    }
}
