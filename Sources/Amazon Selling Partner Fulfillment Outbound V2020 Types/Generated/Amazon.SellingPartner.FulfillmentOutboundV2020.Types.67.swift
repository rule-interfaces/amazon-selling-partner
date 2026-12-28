public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveryPolicy: Hashable, Sendable, JSON.Coded {
        public var message: Amazon.SellingPartner.FulfillmentOutboundV2020.DeliveryMessage?

        public init(message: Amazon.SellingPartner.FulfillmentOutboundV2020.DeliveryMessage? = nil) {
            self.message = message
        }
    }
}
