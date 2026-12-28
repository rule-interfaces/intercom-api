public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TicketTypes: TicketTypes.Interface, Sendable {
        public protocol Interface {
            var attributes: IntercomContracts2.TicketTypes.Attributes { get }
            func get() async throws(Intercom.Failure) -> Intercom.TicketTypeList
            func create(_ request: IntercomContracts2.TicketTypes.Request.Create) async throws(Intercom.Failure) -> Intercom.TicketType?
            func get(ticketTypeId: String) async throws(Intercom.Failure) -> Intercom.TicketType?
            func update(ticketTypeId: String, _ request: IntercomContracts2.TicketTypes.Request.Update) async throws(Intercom.Failure) -> Intercom.TicketType?
        }
    }
}

extension IntercomContracts2.TicketTypes: HTTP.Interface {}

extension IntercomContracts2.TicketTypes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "ticket_types"
    }
}

extension IntercomContracts2.TicketTypes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "ticket_types"
        HTTP.Body.json(IntercomContracts2.TicketTypes.Request.Create.self)
    }
}

extension IntercomContracts2.TicketTypes.GetTicketTypeId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "ticket_types"
        \.ticketTypeId
    }
}

extension IntercomContracts2.TicketTypes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "ticket_types"
        \.ticketTypeId
        HTTP.Body.json(IntercomContracts2.TicketTypes.Request.Update.self)
    }
}

extension IntercomContracts2.TicketTypes {
    public enum Request {}
}

extension IntercomContracts2.TicketTypes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var category: IntercomContracts2.TicketTypes.Request.Create.Category
        public var description: String?
        public var icon: String?
        public var isInternal: Bool?

        public init(name: String, category: IntercomContracts2.TicketTypes.Request.Create.Category, description: String? = nil, icon: String? = nil, isInternal: Bool? = nil) {
            self.name = name
            self.category = category
            self.description = description
            self.icon = icon
            self.isInternal = isInternal
        }
    }
}

extension IntercomContracts2.TicketTypes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var category: IntercomContracts2.TicketTypes.Request.Update.Category?
        public var icon: String?
        public var archived: Bool?
        public var isInternal: Bool?

        public init(
            name: String? = nil,
            description: String? = nil,
            category: IntercomContracts2.TicketTypes.Request.Update.Category? = nil,
            icon: String? = nil,
            archived: Bool? = nil,
            isInternal: Bool? = nil
        ) {
            self.name = name
            self.description = description
            self.category = category
            self.icon = icon
            self.archived = archived
            self.isInternal = isInternal
        }
    }
}

extension IntercomContracts2.TicketTypes.Request.Create.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Customer": .customer
            case "Back-office": .backOffice
            case "Tracker": .tracker
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customer: "Customer"
        case .backOffice: "Back-office"
        case .tracker: "Tracker"
        case .other(let value): value
        }
    }
}

extension IntercomContracts2.TicketTypes.Request.Create {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customer
        case backOffice
        case tracker
        case other(String)
    }
}

extension IntercomContracts2.TicketTypes.Request.Update.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Customer": .customer
            case "Back-office": .backOffice
            case "Tracker": .tracker
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customer: "Customer"
        case .backOffice: "Back-office"
        case .tracker: "Tracker"
        case .other(let value): value
        }
    }
}

extension IntercomContracts2.TicketTypes.Request.Update {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customer
        case backOffice
        case tracker
        case other(String)
    }
}
