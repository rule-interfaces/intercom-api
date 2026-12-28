public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts2.TicketTypes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attributes: Attributes.Interface, Sendable {
        public protocol Interface {
            func create(ticketTypeId: String, _ request: IntercomContracts2.TicketTypes.Attributes.Request.Create) async throws(Intercom.Failure) -> Intercom.TicketTypeAttribute?
            func update(ticketTypeId: String, attributeId: String, _ request: IntercomContracts2.TicketTypes.Attributes.Request.Update) async throws(Intercom.Failure) -> Intercom.TicketTypeAttribute?
        }
    }
}

extension IntercomContracts2.TicketTypes.Attributes: HTTP.Interface {}

extension IntercomContracts2.TicketTypes.Attributes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "ticket_types"
        \.ticketTypeId
        "attributes"
        HTTP.Body.json(IntercomContracts2.TicketTypes.Attributes.Request.Create.self)
    }
}

extension IntercomContracts2.TicketTypes.Attributes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "ticket_types"
        \.ticketTypeId
        "attributes"
        \.attributeId
        HTTP.Body.json(IntercomContracts2.TicketTypes.Attributes.Request.Update.self)
    }
}

extension IntercomContracts2.TicketTypes.Attributes {
    public enum Request {}
}

extension IntercomContracts2.TicketTypes.Attributes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var dataType: IntercomContracts2.TicketTypes.Attributes.Request.Create.DataType
        public var description: String?
        public var requiredToCreate: Bool?
        public var requiredToCreateForContacts: Bool?
        public var visibleOnCreate: Bool?
        public var visibleToContacts: Bool?
        public var multiline: Bool?
        public var listItems: String?
        public var allowMultipleValues: Bool?

        public init(
            name: String,
            dataType: IntercomContracts2.TicketTypes.Attributes.Request.Create.DataType,
            description: String? = nil,
            requiredToCreate: Bool? = nil,
            requiredToCreateForContacts: Bool? = nil,
            visibleOnCreate: Bool? = nil,
            visibleToContacts: Bool? = nil,
            multiline: Bool? = nil,
            listItems: String? = nil,
            allowMultipleValues: Bool? = nil
        ) {
            self.name = name
            self.dataType = dataType
            self.description = description
            self.requiredToCreate = requiredToCreate
            self.requiredToCreateForContacts = requiredToCreateForContacts
            self.visibleOnCreate = visibleOnCreate
            self.visibleToContacts = visibleToContacts
            self.multiline = multiline
            self.listItems = listItems
            self.allowMultipleValues = allowMultipleValues
        }
    }
}

extension IntercomContracts2.TicketTypes.Attributes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var requiredToCreate: Bool?
        public var requiredToCreateForContacts: Bool?
        public var visibleOnCreate: Bool?
        public var visibleToContacts: Bool?
        public var multiline: Bool?
        public var listItems: String?
        public var allowMultipleValues: Bool?
        public var archived: Bool?

        public init(
            name: String? = nil,
            description: String? = nil,
            requiredToCreate: Bool? = nil,
            requiredToCreateForContacts: Bool? = nil,
            visibleOnCreate: Bool? = nil,
            visibleToContacts: Bool? = nil,
            multiline: Bool? = nil,
            listItems: String? = nil,
            allowMultipleValues: Bool? = nil,
            archived: Bool? = nil
        ) {
            self.name = name
            self.description = description
            self.requiredToCreate = requiredToCreate
            self.requiredToCreateForContacts = requiredToCreateForContacts
            self.visibleOnCreate = visibleOnCreate
            self.visibleToContacts = visibleToContacts
            self.multiline = multiline
            self.listItems = listItems
            self.allowMultipleValues = allowMultipleValues
            self.archived = archived
        }
    }
}

extension IntercomContracts2.TicketTypes.Attributes.Request.Create.DataType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "string": .string
            case "list": .list
            case "integer": .integer
            case "decimal": .decimal
            case "boolean": .boolean
            case "datetime": .datetime
            case "files": .files
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "string"
        case .list: "list"
        case .integer: "integer"
        case .decimal: "decimal"
        case .boolean: "boolean"
        case .datetime: "datetime"
        case .files: "files"
        case .other(let value): value
        }
    }
}

extension IntercomContracts2.TicketTypes.Attributes.Request.Create {
    public enum DataType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case list
        case integer
        case decimal
        case boolean
        case datetime
        case files
        case other(String)
    }
}
