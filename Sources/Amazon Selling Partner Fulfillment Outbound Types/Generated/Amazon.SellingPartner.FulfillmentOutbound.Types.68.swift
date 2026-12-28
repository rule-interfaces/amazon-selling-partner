import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderLineItemPaymentOnDelivery: Hashable, Sendable, JSON.Coded {
        @Named("perUnitServicePrice")
        public var perUnitServicePrice: Amazon.SellingPartner.FulfillmentOutbound.Money?

        public init(perUnitServicePrice: Amazon.SellingPartner.FulfillmentOutbound.Money? = nil) {
            self.perUnitServicePrice = perUnitServicePrice
        }
    }
}
