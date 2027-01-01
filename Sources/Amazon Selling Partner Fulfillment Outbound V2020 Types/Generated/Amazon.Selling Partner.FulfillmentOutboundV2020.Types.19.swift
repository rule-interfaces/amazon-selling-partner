import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDeliveryOffersProduct: Hashable, Sendable, JSON.Coded {
        @Named("productIdentifier")
        public var productIdentifier: Amazon.`Selling Partner`.FulfillmentOutboundV2020.ProductIdentifier
        public var amount: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Amount?

        public init(productIdentifier: Amazon.`Selling Partner`.FulfillmentOutboundV2020.ProductIdentifier, amount: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Amount? = nil) {
            self.productIdentifier = productIdentifier
            self.amount = amount
        }
    }
}
