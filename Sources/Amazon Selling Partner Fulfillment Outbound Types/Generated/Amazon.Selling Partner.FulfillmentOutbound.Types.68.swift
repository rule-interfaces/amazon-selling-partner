import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderLineItemPaymentOnDelivery: Hashable, Sendable, JSON.Coded {
        @Named("perUnitServicePrice")
        public var perUnitServicePrice: Amazon.`Selling Partner`.FulfillmentOutbound.Money?

        public init(perUnitServicePrice: Amazon.`Selling Partner`.FulfillmentOutbound.Money? = nil) {
            self.perUnitServicePrice = perUnitServicePrice
        }
    }
}
