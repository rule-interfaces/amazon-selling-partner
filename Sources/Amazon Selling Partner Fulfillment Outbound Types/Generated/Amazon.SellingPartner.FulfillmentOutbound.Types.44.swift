import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewPlannedShipmentItem: Hashable, Sendable, JSON.Coded {
        @Named("productIdentifier")
        public var productIdentifier: Amazon.SellingPartner.FulfillmentOutbound.ProductIdentifier
        public var amount: Amazon.SellingPartner.FulfillmentOutbound.Amount

        public init(productIdentifier: Amazon.SellingPartner.FulfillmentOutbound.ProductIdentifier, amount: Amazon.SellingPartner.FulfillmentOutbound.Amount) {
            self.productIdentifier = productIdentifier
            self.amount = amount
        }
    }
}
