import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduledDeliveryInfo: Hashable, Sendable, JSON.Coded {
        @Named("deliveryTimeZone")
        public var deliveryTimeZone: String
        @Named("deliveryWindows")
        public var deliveryWindows: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.DeliveryWindow]

        public init(deliveryTimeZone: String, deliveryWindows: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.DeliveryWindow]) {
            self.deliveryTimeZone = deliveryTimeZone
            self.deliveryWindows = deliveryWindows
        }
    }
}
