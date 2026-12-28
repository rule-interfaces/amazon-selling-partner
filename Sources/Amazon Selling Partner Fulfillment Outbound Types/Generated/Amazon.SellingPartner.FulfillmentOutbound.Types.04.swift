public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewLineItem: Hashable, Sendable, JSON.Coded {
        public var product: Amazon.SellingPartner.FulfillmentOutbound.PreviewProduct
        public var amount: Amazon.SellingPartner.FulfillmentOutbound.Amount

        public init(product: Amazon.SellingPartner.FulfillmentOutbound.PreviewProduct, amount: Amazon.SellingPartner.FulfillmentOutbound.Amount) {
            self.product = product
            self.amount = amount
        }
    }
}
