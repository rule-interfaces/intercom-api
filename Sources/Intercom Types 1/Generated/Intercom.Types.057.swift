public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataAttribute: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: Int64?
        public var model: Intercom.DataAttribute.Model?
        public var name: String?
        public var fullName: String?
        public var label: String?
        public var description: String?
        public var dataType: Intercom.DataAttribute.DataType?
        public var options: [String]?
        public var apiWritable: Bool?
        public var messengerWritable: Bool?
        public var uiWritable: Bool?
        public var custom: Bool?
        public var archived: Bool?
        public var createdAt: Int64?
        public var updatedAt: Int64?
        public var adminId: String?

        public init(
            type: String? = nil,
            id: Int64? = nil,
            model: Intercom.DataAttribute.Model? = nil,
            name: String? = nil,
            fullName: String? = nil,
            label: String? = nil,
            description: String? = nil,
            dataType: Intercom.DataAttribute.DataType? = nil,
            options: [String]? = nil,
            apiWritable: Bool? = nil,
            messengerWritable: Bool? = nil,
            uiWritable: Bool? = nil,
            custom: Bool? = nil,
            archived: Bool? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil,
            adminId: String? = nil
        ) {
            self.type = type
            self.id = id
            self.model = model
            self.name = name
            self.fullName = fullName
            self.label = label
            self.description = description
            self.dataType = dataType
            self.options = options
            self.apiWritable = apiWritable
            self.messengerWritable = messengerWritable
            self.uiWritable = uiWritable
            self.custom = custom
            self.archived = archived
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.adminId = adminId
        }
    }
}

extension Intercom.DataAttribute.Model {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact": .contact
            case "company": .company
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contact: "contact"
        case .company: "company"
        case .other(let value): value
        }
    }
}

extension Intercom.DataAttribute.DataType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "string": .string
            case "integer": .integer
            case "float": .float
            case "boolean": .boolean
            case "date": .date
            case "datetime": .datetime
            case "relationship": .relationship
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "string"
        case .integer: "integer"
        case .float: "float"
        case .boolean: "boolean"
        case .date: "date"
        case .datetime: "datetime"
        case .relationship: "relationship"
        case .other(let value): value
        }
    }
}

extension Intercom.DataAttribute {
    public enum Model: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contact
        case company
        case other(String)
    }
}

extension Intercom.DataAttribute {
    public enum DataType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case integer
        case float
        case boolean
        case date
        case datetime
        case relationship
        case other(String)
    }
}
