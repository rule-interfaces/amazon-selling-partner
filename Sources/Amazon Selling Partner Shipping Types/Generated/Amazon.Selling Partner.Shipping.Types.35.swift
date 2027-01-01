import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingPromiseSet: Hashable, Sendable, JSON.Coded {
        @Named("deliveryWindow")
        public var deliveryWindow: Amazon.`Selling Partner`.Shipping.TimeRange?
        @Named("receiveWindow")
        public var receiveWindow: Amazon.`Selling Partner`.Shipping.TimeRange?

        public init(deliveryWindow: Amazon.`Selling Partner`.Shipping.TimeRange? = nil, receiveWindow: Amazon.`Selling Partner`.Shipping.TimeRange? = nil) {
            self.deliveryWindow = deliveryWindow
            self.receiveWindow = receiveWindow
        }
    }
}
