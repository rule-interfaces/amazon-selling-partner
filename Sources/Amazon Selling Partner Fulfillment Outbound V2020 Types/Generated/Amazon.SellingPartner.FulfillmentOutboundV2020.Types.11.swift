import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveryPreferences: Hashable, Sendable, JSON.Coded {
        @Named("deliveryInstructions")
        public var deliveryInstructions: String?
        @Named("dropOffLocation")
        public var dropOffLocation: Amazon.SellingPartner.FulfillmentOutboundV2020.DropOffLocation?

        public init(deliveryInstructions: String? = nil, dropOffLocation: Amazon.SellingPartner.FulfillmentOutboundV2020.DropOffLocation? = nil) {
            self.deliveryInstructions = deliveryInstructions
            self.dropOffLocation = dropOffLocation
        }
    }
}
