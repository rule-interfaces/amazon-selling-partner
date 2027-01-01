public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewLineItem: Hashable, Sendable, JSON.Coded {
        public var product: Amazon.`Selling Partner`.FulfillmentOutbound.PreviewProduct
        public var amount: Amazon.`Selling Partner`.FulfillmentOutbound.Amount

        public init(product: Amazon.`Selling Partner`.FulfillmentOutbound.PreviewProduct, amount: Amazon.`Selling Partner`.FulfillmentOutbound.Amount) {
            self.product = product
            self.amount = amount
        }
    }
}
