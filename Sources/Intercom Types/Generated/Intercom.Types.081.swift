public import Coder
public import IETF_RFC_3339
public import Intercom_Types_1
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommerceOrderEventOrder: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var currencyCode: String
        public var totalPrice: Double
        public var orderedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var lineItems: [Intercom.EcommerceOrderEventLineItem]
        public var status: Intercom.EcommerceOrderEventOrder.Status?
        public var customer: Intercom.EcommerceOrderEventOrder.Customer?
        public var finConversationId: String?

        public init(
            id: String,
            currencyCode: String,
            totalPrice: Double,
            orderedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lineItems: [Intercom.EcommerceOrderEventLineItem],
            status: Intercom.EcommerceOrderEventOrder.Status? = nil,
            customer: Intercom.EcommerceOrderEventOrder.Customer? = nil,
            finConversationId: String? = nil
        ) {
            self.id = id
            self.currencyCode = currencyCode
            self.totalPrice = totalPrice
            self.orderedAt = orderedAt
            self.updatedAt = updatedAt
            self.lineItems = lineItems
            self.status = status
            self.customer = customer
            self.finConversationId = finConversationId
        }
    }
}

extension Intercom.EcommerceOrderEventOrder.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "authorized": .authorized
            case "partially_paid": .partiallyPaid
            case "paid": .paid
            case "partially_refunded": .partiallyRefunded
            case "refunded": .refunded
            case "voided": .voided
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .authorized: "authorized"
        case .partiallyPaid: "partially_paid"
        case .paid: "paid"
        case .partiallyRefunded: "partially_refunded"
        case .refunded: "refunded"
        case .voided: "voided"
        case .other(let value): value
        }
    }
}

extension Intercom.EcommerceOrderEventOrder {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case authorized
        case partiallyPaid
        case paid
        case partiallyRefunded
        case refunded
        case voided
        case other(String)
    }
}

extension Intercom.EcommerceOrderEventOrder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Customer: Hashable, Sendable, JSON.Coded {
        public var email: String?

        public init(email: String? = nil) {
            self.email = email
        }
    }
}
