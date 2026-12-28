import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfferDestination: Hashable, Sendable, JSON.Coded {
        @Named("deliveryAddress")
        public var deliveryAddress: Amazon.SellingPartner.FulfillmentOutbound.VariablePrecisionAddress?
        @Named("ipAddress")
        public var ipAddress: String?

        public init(deliveryAddress: Amazon.SellingPartner.FulfillmentOutbound.VariablePrecisionAddress? = nil, ipAddress: String? = nil) {
            self.deliveryAddress = deliveryAddress
            self.ipAddress = ipAddress
        }
    }
}
