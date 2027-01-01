import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfferItem: Hashable, Sendable, JSON.Coded {
        @Named("productIdentifier")
        public var productIdentifier: Amazon.`Selling Partner`.FulfillmentOutbound.ProductIdentifier?

        public init(productIdentifier: Amazon.`Selling Partner`.FulfillmentOutbound.ProductIdentifier? = nil) {
            self.productIdentifier = productIdentifier
        }
    }
}
