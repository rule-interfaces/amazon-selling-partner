import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewPlannedShipmentItem: Hashable, Sendable, JSON.Coded {
        @Named("productIdentifier")
        public var productIdentifier: Amazon.`Selling Partner`.FulfillmentOutbound.ProductIdentifier
        public var amount: Amazon.`Selling Partner`.FulfillmentOutbound.Amount

        public init(productIdentifier: Amazon.`Selling Partner`.FulfillmentOutbound.ProductIdentifier, amount: Amazon.`Selling Partner`.FulfillmentOutbound.Amount) {
            self.productIdentifier = productIdentifier
            self.amount = amount
        }
    }
}
