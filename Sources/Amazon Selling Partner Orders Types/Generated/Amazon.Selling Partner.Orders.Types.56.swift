import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemShipping: Hashable, Sendable, JSON.Coded {
        @Named("scheduledDeliveryWindow")
        public var scheduledDeliveryWindow: Amazon.`Selling Partner`.Orders.DateTimeRange?
        @Named("shippingConstraints")
        public var shippingConstraints: Amazon.`Selling Partner`.Orders.ItemShippingConstraints?
        @Named("internationalShipping")
        public var internationalShipping: Amazon.`Selling Partner`.Orders.ItemInternationalShipping?

        public init(
            scheduledDeliveryWindow: Amazon.`Selling Partner`.Orders.DateTimeRange? = nil,
            shippingConstraints: Amazon.`Selling Partner`.Orders.ItemShippingConstraints? = nil,
            internationalShipping: Amazon.`Selling Partner`.Orders.ItemInternationalShipping? = nil
        ) {
            self.scheduledDeliveryWindow = scheduledDeliveryWindow
            self.shippingConstraints = shippingConstraints
            self.internationalShipping = internationalShipping
        }
    }
}
