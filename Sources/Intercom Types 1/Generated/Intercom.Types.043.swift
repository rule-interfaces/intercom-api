public import JSON
public import JSON_Macros

extension Intercom {
    public enum CustomerRequest: Hashable, Sendable, JSON.Coded {
        indirect case intercomUserId(Intercom.CustomerRequest.IntercomUserId)
        indirect case userId(Intercom.CustomerRequest.UserId)
        indirect case email(Intercom.CustomerRequest.Email)
        case other(JSON)
    }
}

extension Intercom.CustomerRequest {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Intercom.has(json, ["intercom_user_id"]) { return .intercomUserId(try Intercom.CustomerRequest.IntercomUserId.coder.parse(json: json)) }
                if json.isObject && Intercom.has(json, ["user_id"]) { return .userId(try Intercom.CustomerRequest.UserId.coder.parse(json: json)) }
                if json.isObject && Intercom.has(json, ["email"]) { return .email(try Intercom.CustomerRequest.Email.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .intercomUserId(let value): try Intercom.CustomerRequest.IntercomUserId.coder.json(value)
                case .userId(let value): try Intercom.CustomerRequest.UserId.coder.json(value)
                case .email(let value): try Intercom.CustomerRequest.Email.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Intercom.CustomerRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntercomUserId: Hashable, Sendable, JSON.Coded {
        public var intercomUserId: String

        public init(intercomUserId: String) {
            self.intercomUserId = intercomUserId
        }
    }
}

extension Intercom.CustomerRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserId: Hashable, Sendable, JSON.Coded {
        public var userId: String

        public init(userId: String) {
            self.userId = userId
        }
    }
}

extension Intercom.CustomerRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Email: Hashable, Sendable, JSON.Coded {
        public var email: String

        public init(email: String) {
            self.email = email
        }
    }
}
