import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewDestination: Hashable, Sendable, JSON.Coded {
        @Named("deliveryAddress")
        public var deliveryAddress: Amazon.`Selling Partner`.FulfillmentOutbound.Address

        public init(deliveryAddress: Amazon.`Selling Partner`.FulfillmentOutbound.Address) {
            self.deliveryAddress = deliveryAddress
        }
    }
}
