import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recipient: Hashable, Sendable, JSON.Coded {
        @Named("deliveryAddress")
        public var deliveryAddress: Amazon.SellingPartner.Orders.CustomerAddress?
        @Named("deliveryPreference")
        public var deliveryPreference: Amazon.SellingPartner.Orders.DeliveryPreference?

        public init(deliveryAddress: Amazon.SellingPartner.Orders.CustomerAddress? = nil, deliveryPreference: Amazon.SellingPartner.Orders.DeliveryPreference? = nil) {
            self.deliveryAddress = deliveryAddress
            self.deliveryPreference = deliveryPreference
        }
    }
}
