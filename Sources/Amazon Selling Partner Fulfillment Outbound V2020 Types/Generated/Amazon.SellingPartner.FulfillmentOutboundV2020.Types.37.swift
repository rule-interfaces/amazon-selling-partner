import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Destination: Hashable, Sendable, JSON.Coded {
        @Named("deliveryAddress")
        public var deliveryAddress: Amazon.SellingPartner.FulfillmentOutboundV2020.VariablePrecisionAddress?
        @Named("ipAddress")
        public var ipAddress: String?

        public init(deliveryAddress: Amazon.SellingPartner.FulfillmentOutboundV2020.VariablePrecisionAddress? = nil, ipAddress: String? = nil) {
            self.deliveryAddress = deliveryAddress
            self.ipAddress = ipAddress
        }
    }
}
