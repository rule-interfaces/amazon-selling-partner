import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfferItem: Hashable, Sendable, JSON.Coded {
        @Named("productIdentifier")
        public var productIdentifier: Amazon.SellingPartner.FulfillmentOutbound.ProductIdentifier?

        public init(productIdentifier: Amazon.SellingPartner.FulfillmentOutbound.ProductIdentifier? = nil) {
            self.productIdentifier = productIdentifier
        }
    }
}
