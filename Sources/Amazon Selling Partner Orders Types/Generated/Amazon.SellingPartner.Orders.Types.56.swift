import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemShipping: Hashable, Sendable, JSON.Coded {
        @Named("scheduledDeliveryWindow")
        public var scheduledDeliveryWindow: Amazon.SellingPartner.Orders.DateTimeRange?
        @Named("shippingConstraints")
        public var shippingConstraints: Amazon.SellingPartner.Orders.ItemShippingConstraints?
        @Named("internationalShipping")
        public var internationalShipping: Amazon.SellingPartner.Orders.ItemInternationalShipping?

        public init(
            scheduledDeliveryWindow: Amazon.SellingPartner.Orders.DateTimeRange? = nil,
            shippingConstraints: Amazon.SellingPartner.Orders.ItemShippingConstraints? = nil,
            internationalShipping: Amazon.SellingPartner.Orders.ItemInternationalShipping? = nil
        ) {
            self.scheduledDeliveryWindow = scheduledDeliveryWindow
            self.shippingConstraints = shippingConstraints
            self.internationalShipping = internationalShipping
        }
    }
}
