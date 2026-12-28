public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcommerceOrderEventLineItem: Hashable, Sendable, JSON.Coded {
        public var productId: String
        public var variantId: String?
        public var quantity: Int64?
        public var price: Double?

        public init(productId: String, variantId: String? = nil, quantity: Int64? = nil, price: Double? = nil) {
            self.productId = productId
            self.variantId = variantId
            self.quantity = quantity
            self.price = price
        }
    }
}
