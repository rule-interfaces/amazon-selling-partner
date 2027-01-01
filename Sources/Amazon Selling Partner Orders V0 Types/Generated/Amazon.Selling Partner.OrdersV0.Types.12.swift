import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderAddress: Hashable, Sendable, JSON.Coded {
        @Named("AmazonOrderId")
        public var amazonOrderId: String
        @Named("BuyerCompanyName")
        public var buyerCompanyName: String?
        @Named("ShippingAddress")
        public var shippingAddress: Amazon.`Selling Partner`.OrdersV0.Address?
        @Named("DeliveryPreferences")
        public var deliveryPreferences: Amazon.`Selling Partner`.OrdersV0.DeliveryPreferences?

        public init(
            amazonOrderId: String,
            buyerCompanyName: String? = nil,
            shippingAddress: Amazon.`Selling Partner`.OrdersV0.Address? = nil,
            deliveryPreferences: Amazon.`Selling Partner`.OrdersV0.DeliveryPreferences? = nil
        ) {
            self.amazonOrderId = amazonOrderId
            self.buyerCompanyName = buyerCompanyName
            self.shippingAddress = shippingAddress
            self.deliveryPreferences = deliveryPreferences
        }
    }
}
