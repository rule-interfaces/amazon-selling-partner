import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingPromiseSet: Hashable, Sendable, JSON.Coded {
        @Named("deliveryWindow")
        public var deliveryWindow: Amazon.SellingPartner.Shipping.TimeRange?
        @Named("receiveWindow")
        public var receiveWindow: Amazon.SellingPartner.Shipping.TimeRange?

        public init(deliveryWindow: Amazon.SellingPartner.Shipping.TimeRange? = nil, receiveWindow: Amazon.SellingPartner.Shipping.TimeRange? = nil) {
            self.deliveryWindow = deliveryWindow
            self.receiveWindow = receiveWindow
        }
    }
}
