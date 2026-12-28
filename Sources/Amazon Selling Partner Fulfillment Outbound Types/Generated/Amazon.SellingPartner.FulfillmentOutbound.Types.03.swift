import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewDestination: Hashable, Sendable, JSON.Coded {
        @Named("deliveryAddress")
        public var deliveryAddress: Amazon.SellingPartner.FulfillmentOutbound.Address

        public init(deliveryAddress: Amazon.SellingPartner.FulfillmentOutbound.Address) {
            self.deliveryAddress = deliveryAddress
        }
    }
}
