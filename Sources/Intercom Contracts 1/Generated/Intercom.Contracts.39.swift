public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts1.Fin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Csat: Csat.Interface, Sendable {
        public protocol Interface {
            func create(_ request: IntercomContracts1.Fin.Csat.Request.Create) async throws(Intercom.Failure) -> IntercomContracts1.Fin.Csat.Reply.Create
        }
    }
}

extension IntercomContracts1.Fin.Csat: HTTP.Interface {}

extension IntercomContracts1.Fin.Csat.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "fin/csat"
        HTTP.Body.json(IntercomContracts1.Fin.Csat.Request.Create.self)
    }
}

extension IntercomContracts1.Fin.Csat {
    public enum Request {}
}

extension IntercomContracts1.Fin.Csat.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var conversationId: String
        public var rating: IntercomContracts1.Fin.Csat.Request.Create.Rating
        public var remark: String?

        public init(conversationId: String, rating: IntercomContracts1.Fin.Csat.Request.Create.Rating, remark: String? = nil) {
            self.conversationId = conversationId
            self.rating = rating
            self.remark = remark
        }
    }
}

extension IntercomContracts1.Fin.Csat {
    public enum Reply {}
}

extension IntercomContracts1.Fin.Csat.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var conversationId: String?
        public var rating: IntercomContracts1.Fin.Csat.Reply.Create.Rating?
        public var status: String?

        public init(conversationId: String? = nil, rating: IntercomContracts1.Fin.Csat.Reply.Create.Rating? = nil, status: String? = nil) {
            self.conversationId = conversationId
            self.rating = rating
            self.status = status
        }
    }
}

extension IntercomContracts1.Fin.Csat.Request.Create.Rating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "terrible": .terrible
            case "bad": .bad
            case "ok": .ok
            case "good": .good
            case "amazing": .amazing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .terrible: "terrible"
        case .bad: "bad"
        case .ok: "ok"
        case .good: "good"
        case .amazing: "amazing"
        case .other(let value): value
        }
    }
}

extension IntercomContracts1.Fin.Csat.Request.Create {
    public enum Rating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case terrible
        case bad
        case ok
        case good
        case amazing
        case other(String)
    }
}

extension IntercomContracts1.Fin.Csat.Reply.Create.Rating {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "terrible": .terrible
            case "bad": .bad
            case "ok": .ok
            case "good": .good
            case "amazing": .amazing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .terrible: "terrible"
        case .bad: "bad"
        case .ok: "ok"
        case .good: "good"
        case .amazing: "amazing"
        case .other(let value): value
        }
    }
}

extension IntercomContracts1.Fin.Csat.Reply.Create {
    public enum Rating: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case terrible
        case bad
        case ok
        case good
        case amazing
        case other(String)
    }
}
