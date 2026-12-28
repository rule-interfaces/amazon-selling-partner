import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDeliveryOffersProduct: Hashable, Sendable, JSON.Coded {
        @Named("productIdentifier")
        public var productIdentifier: Amazon.SellingPartner.FulfillmentOutboundV2020.ProductIdentifier
        public var amount: Amazon.SellingPartner.FulfillmentOutboundV2020.Amount?

        public init(productIdentifier: Amazon.SellingPartner.FulfillmentOutboundV2020.ProductIdentifier, amount: Amazon.SellingPartner.FulfillmentOutboundV2020.Amount? = nil) {
            self.productIdentifier = productIdentifier
            self.amount = amount
        }
    }
}
