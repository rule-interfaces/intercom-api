public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DataAttributes: DataAttributes.Interface, Sendable {
        public protocol Interface {
            func get(_ query: IntercomContracts2.DataAttributes.Request.GetQuery) async throws(Intercom.Failure) -> Intercom.DataAttributeList
            func create(_ request: IntercomContracts2.DataAttributes.Request.Create) async throws(Intercom.Failure) -> Intercom.DataAttribute
            func update(dataAttributeId: Int64, _ request: IntercomContracts2.DataAttributes.Request.Update) async throws(Intercom.Failure) -> Intercom.DataAttribute
        }
    }
}

extension IntercomContracts2.DataAttributes: HTTP.Interface {}

extension IntercomContracts2.DataAttributes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "data_attributes"
        HTTP.Query.form(IntercomContracts2.DataAttributes.Request.GetQuery.self)
    }
}

extension IntercomContracts2.DataAttributes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "data_attributes"
        HTTP.Body.json(IntercomContracts2.DataAttributes.Request.Create.self)
    }
}

extension IntercomContracts2.DataAttributes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "data_attributes"
        \.dataAttributeId
        HTTP.Body.json(IntercomContracts2.DataAttributes.Request.Update.self)
    }
}

extension IntercomContracts2.DataAttributes {
    public enum Request {}
}

extension IntercomContracts2.DataAttributes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var model: IntercomContracts2.DataAttributes.Request.GetQuery.Model?
        public var includeArchived: Bool?

        public init(model: IntercomContracts2.DataAttributes.Request.GetQuery.Model? = nil, includeArchived: Bool? = nil) {
            self.model = model
            self.includeArchived = includeArchived
        }
    }
}

extension IntercomContracts2.DataAttributes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var model: IntercomContracts2.DataAttributes.Request.Create.Model
        public var dataType: IntercomContracts2.DataAttributes.Request.Create.DataType
        public var description: String?
        public var messengerWritable: Bool?
        public var options: [IntercomContracts2.DataAttributes.Request.Create.Options]?

        public init(
            name: String,
            model: IntercomContracts2.DataAttributes.Request.Create.Model,
            dataType: IntercomContracts2.DataAttributes.Request.Create.DataType,
            description: String? = nil,
            messengerWritable: Bool? = nil,
            options: [IntercomContracts2.DataAttributes.Request.Create.Options]? = nil
        ) {
            self.name = name
            self.model = model
            self.dataType = dataType
            self.description = description
            self.messengerWritable = messengerWritable
            self.options = options
        }
    }
}

extension IntercomContracts2.DataAttributes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var options: [IntercomContracts2.DataAttributes.Request.Update.Options]
        public var archived: Bool?
        public var description: String?
        public var messengerWritable: Bool?

        public init(options: [IntercomContracts2.DataAttributes.Request.Update.Options], archived: Bool? = nil, description: String? = nil, messengerWritable: Bool? = nil) {
            self.options = options
            self.archived = archived
            self.description = description
            self.messengerWritable = messengerWritable
        }
    }
}

extension IntercomContracts2.DataAttributes.Request.GetQuery.Model {
    public var description: String { rawValue }
}

extension IntercomContracts2.DataAttributes.Request.GetQuery {
    public enum Model: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case contact
        case company
    }
}

extension IntercomContracts2.DataAttributes.Request.Create.Model {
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

extension IntercomContracts2.DataAttributes.Request.Create.DataType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "options": .options
            case "string": .string
            case "integer": .integer
            case "float": .float
            case "boolean": .boolean
            case "date": .date
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .options: "options"
        case .string: "string"
        case .integer: "integer"
        case .float: "float"
        case .boolean: "boolean"
        case .date: "date"
        case .other(let value): value
        }
    }
}

extension IntercomContracts2.DataAttributes.Request.Create {
    public enum Model: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contact
        case company
        case other(String)
    }
}

extension IntercomContracts2.DataAttributes.Request.Create {
    public enum DataType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case options
        case string
        case integer
        case float
        case boolean
        case date
        case other(String)
    }
}

extension IntercomContracts2.DataAttributes.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        public var value: String?

        public init(value: String? = nil) {
            self.value = value
        }
    }
}

extension IntercomContracts2.DataAttributes.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        public var value: String?

        public init(value: String? = nil) {
            self.value = value
        }
    }
}
