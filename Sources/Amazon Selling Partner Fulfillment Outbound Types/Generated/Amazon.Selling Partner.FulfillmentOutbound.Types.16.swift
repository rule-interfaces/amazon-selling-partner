import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateOrderLineItem: Hashable, Sendable, JSON.Coded {
        @Named("lineItemId")
        public var lineItemId: String
        public var product: Amazon.`Selling Partner`.FulfillmentOutbound.OrderProduct
        public var amount: Amazon.`Selling Partner`.FulfillmentOutbound.Amount
        @Named("fulfillmentConfiguration")
        public var fulfillmentConfiguration: Amazon.`Selling Partner`.FulfillmentOutbound.LineItemFulfillmentConfiguration?

        public init(
            lineItemId: String,
            product: Amazon.`Selling Partner`.FulfillmentOutbound.OrderProduct,
            amount: Amazon.`Selling Partner`.FulfillmentOutbound.Amount,
            fulfillmentConfiguration: Amazon.`Selling Partner`.FulfillmentOutbound.LineItemFulfillmentConfiguration? = nil
        ) {
            self.lineItemId = lineItemId
            self.product = product
            self.amount = amount
            self.fulfillmentConfiguration = fulfillmentConfiguration
        }
    }
}
