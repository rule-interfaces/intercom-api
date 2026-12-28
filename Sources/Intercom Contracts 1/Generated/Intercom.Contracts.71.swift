public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts1.Contacts.Merge {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Preview: Preview.Interface, Sendable {
        public protocol Interface {
            func create(_ request: IntercomContracts1.Contacts.Merge.Preview.Request.Create) async throws(Intercom.Failure) -> Intercom.MergePreviewResponse
        }
    }
}

extension IntercomContracts1.Contacts.Merge.Preview: HTTP.Interface {}

extension IntercomContracts1.Contacts.Merge.Preview.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "contacts/merge/preview"
        HTTP.Body.json(IntercomContracts1.Contacts.Merge.Preview.Request.Create.self)
    }
}

extension IntercomContracts1.Contacts.Merge.Preview {
    public enum Request {}
}

extension IntercomContracts1.Contacts.Merge.Preview.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var from: String
        public var into: String
        public var skipDuplicateValidation: Bool?
        public var customAttributeNames: [String]?

        public init(from: String, into: String, skipDuplicateValidation: Bool? = nil, customAttributeNames: [String]? = nil) {
            self.from = from
            self.into = into
            self.skipDuplicateValidation = skipDuplicateValidation
            self.customAttributeNames = customAttributeNames
        }
    }
}
