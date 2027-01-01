import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewDeliveryOffer: Hashable, Sendable, JSON.Coded {
        @Named("estimatedPrice")
        public var estimatedPrice: Amazon.`Selling Partner`.FulfillmentOutbound.EstimatedPrice?
        @Named("fulfillmentConfiguration")
        public var fulfillmentConfiguration: Amazon.`Selling Partner`.FulfillmentOutbound.PreviewOfferFulfillmentConfiguration?

        public init(
            estimatedPrice: Amazon.`Selling Partner`.FulfillmentOutbound.EstimatedPrice? = nil,
            fulfillmentConfiguration: Amazon.`Selling Partner`.FulfillmentOutbound.PreviewOfferFulfillmentConfiguration? = nil
        ) {
            self.estimatedPrice = estimatedPrice
            self.fulfillmentConfiguration = fulfillmentConfiguration
        }
    }
}
