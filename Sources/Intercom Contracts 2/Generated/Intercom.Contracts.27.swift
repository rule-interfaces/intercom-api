public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension IntercomContracts2.Ecommerce {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connectors: Connectors.Interface, Sendable {
        public protocol Interface {
            func catalog(
                importSourceId: String,
                _ request: IntercomContracts2.Ecommerce.Connectors.Request.Catalog
            ) async throws(Intercom.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, IntercomContracts2.Ecommerce.Connectors.Reply.CatalogReply>
            func events(importSourceId: String, _ request: IntercomContracts2.Ecommerce.Connectors.Request.Events) async throws(Intercom.Failure) -> Intercom.EcommerceProductEventResponse
        }
    }
}

extension IntercomContracts2.Ecommerce.Connectors: HTTP.Interface {}

extension IntercomContracts2.Ecommerce.Connectors.Catalog: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "ecommerce/connectors"
        \.importSourceId
        "catalog"
        HTTP.Body.multipart(IntercomContracts2.Ecommerce.Connectors.Request.Catalog.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<IntercomContracts2.Ecommerce.Connectors.Reply.CatalogReply>>, Intercom.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), IntercomContracts2.Ecommerce.Connectors.Reply.CatalogReply.coder), or: Intercom.Failure.refusal)
    }
}

extension IntercomContracts2.Ecommerce.Connectors.Events: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "ecommerce/connectors"
        \.importSourceId
        "events"
        HTTP.Body.json(IntercomContracts2.Ecommerce.Connectors.Request.Events.self)
    }
}

extension IntercomContracts2.Ecommerce.Connectors {
    public enum Request {}
}

extension IntercomContracts2.Ecommerce.Connectors.Request {
    public struct Catalog: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var catalog: HTTP.Body.Multipart.File?
        public var finalize: IntercomContracts2.Ecommerce.Connectors.Request.Catalog.Values.Finalize?
        public var importJobId: Int64?
        public var partNumber: Int64?

        public init(
            catalog: HTTP.Body.Multipart.File? = nil,
            finalize: IntercomContracts2.Ecommerce.Connectors.Request.Catalog.Values.Finalize? = nil,
            importJobId: Int64? = nil,
            partNumber: Int64? = nil
        ) {
            self.catalog = catalog
            self.finalize = finalize
            self.importJobId = importJobId
            self.partNumber = partNumber
        }
    }
}

extension IntercomContracts2.Ecommerce.Connectors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Events: Hashable, Sendable, JSON.Coded {
        public var type: IntercomContracts2.Ecommerce.Connectors.Request.Events.TypeValue
        public var occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var data: IntercomContracts2.Ecommerce.Connectors.Request.Events.Data

        public init(
            type: IntercomContracts2.Ecommerce.Connectors.Request.Events.TypeValue,
            occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            data: IntercomContracts2.Ecommerce.Connectors.Request.Events.Data
        ) {
            self.type = type
            self.occurredAt = occurredAt
            self.data = data
        }
    }
}

extension IntercomContracts2.Ecommerce.Connectors {
    public enum Reply {}
}

extension IntercomContracts2.Ecommerce.Connectors.Reply {
    public enum CatalogReply: Hashable, Sendable {
        case ok(Intercom.EcommerceCatalogUploadPartResponse)
        case accepted(Intercom.EcommerceCatalogUploadResponse)
    }
}

extension IntercomContracts2.Ecommerce.Connectors.Request.Catalog.Values.Finalize {
    public var description: String { rawValue }
}

extension IntercomContracts2.Ecommerce.Connectors.Request.Catalog.Values {
    public enum Finalize: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension IntercomContracts2.Ecommerce.Connectors.Request.Catalog {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(catalog: files["catalog"]?.first, finalize: values.finalize, importJobId: values.importJobId, partNumber: values.partNumber)
    }

    public var values: Values { .init(finalize: finalize, importJobId: importJobId, partNumber: partNumber) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["catalog"] = catalog.map { [$0] }
        return parts
    }
}

extension IntercomContracts2.Ecommerce.Connectors.Request.Catalog {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var finalize: IntercomContracts2.Ecommerce.Connectors.Request.Catalog.Values.Finalize?
        public var importJobId: Int64?
        public var partNumber: Int64?

        public init(finalize: IntercomContracts2.Ecommerce.Connectors.Request.Catalog.Values.Finalize? = nil, importJobId: Int64? = nil, partNumber: Int64? = nil) {
            self.finalize = finalize
            self.importJobId = importJobId
            self.partNumber = partNumber
        }
    }
}

extension IntercomContracts2.Ecommerce.Connectors.Reply.CatalogReply {
    static var coder: HTTP.Reply.Cases<IntercomContracts2.Ecommerce.Connectors.Reply.CatalogReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(Intercom.EcommerceCatalogUploadPartResponse.coder).parse(&reply))
                case 202: .accepted(try HTTP.Reply.JSON(Intercom.EcommerceCatalogUploadResponse.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: { (value: IntercomContracts2.Ecommerce.Connectors.Reply.CatalogReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(Intercom.EcommerceCatalogUploadPartResponse.coder).serialize(value, into: &reply)
                case (.accepted(let value), 202): try HTTP.Reply.JSON(Intercom.EcommerceCatalogUploadResponse.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}

extension IntercomContracts2.Ecommerce.Connectors.Request.Events.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "product.created": .productCreated
            case "product.updated": .productUpdated
            case "product.deleted": .productDeleted
            case "order.created": .orderCreated
            case "order.updated": .orderUpdated
            case "order.deleted": .orderDeleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .productCreated: "product.created"
        case .productUpdated: "product.updated"
        case .productDeleted: "product.deleted"
        case .orderCreated: "order.created"
        case .orderUpdated: "order.updated"
        case .orderDeleted: "order.deleted"
        case .other(let value): value
        }
    }
}

extension IntercomContracts2.Ecommerce.Connectors.Request.Events {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case productCreated
        case productUpdated
        case productDeleted
        case orderCreated
        case orderUpdated
        case orderDeleted
        case other(String)
    }
}

extension IntercomContracts2.Ecommerce.Connectors.Request.Events {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var product: Intercom.EcommerceProductEventProduct?
        public var productId: String?
        public var order: Intercom.EcommerceOrderEventOrder?
        public var orderId: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            product: Intercom.EcommerceProductEventProduct? = nil,
            productId: String? = nil,
            order: Intercom.EcommerceOrderEventOrder? = nil,
            orderId: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.product = product
            self.productId = productId
            self.order = order
            self.orderId = orderId
            self.updatedAt = updatedAt
        }
    }
}
