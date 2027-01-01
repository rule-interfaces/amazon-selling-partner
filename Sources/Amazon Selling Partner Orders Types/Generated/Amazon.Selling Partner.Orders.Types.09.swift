import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recipient: Hashable, Sendable, JSON.Coded {
        @Named("deliveryAddress")
        public var deliveryAddress: Amazon.`Selling Partner`.Orders.CustomerAddress?
        @Named("deliveryPreference")
        public var deliveryPreference: Amazon.`Selling Partner`.Orders.DeliveryPreference?

        public init(deliveryAddress: Amazon.`Selling Partner`.Orders.CustomerAddress? = nil, deliveryPreference: Amazon.`Selling Partner`.Orders.DeliveryPreference? = nil) {
            self.deliveryAddress = deliveryAddress
            self.deliveryPreference = deliveryPreference
        }
    }
}
