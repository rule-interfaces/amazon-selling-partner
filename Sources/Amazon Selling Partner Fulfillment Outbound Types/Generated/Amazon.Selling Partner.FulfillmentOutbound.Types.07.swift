import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfferDestination: Hashable, Sendable, JSON.Coded {
        @Named("deliveryAddress")
        public var deliveryAddress: Amazon.`Selling Partner`.FulfillmentOutbound.VariablePrecisionAddress?
        @Named("ipAddress")
        public var ipAddress: String?

        public init(deliveryAddress: Amazon.`Selling Partner`.FulfillmentOutbound.VariablePrecisionAddress? = nil, ipAddress: String? = nil) {
            self.deliveryAddress = deliveryAddress
            self.ipAddress = ipAddress
        }
    }
}
