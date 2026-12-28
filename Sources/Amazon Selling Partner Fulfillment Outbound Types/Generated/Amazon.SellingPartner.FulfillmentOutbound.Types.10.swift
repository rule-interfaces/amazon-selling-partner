import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tracking: Hashable, Sendable, JSON.Coded {
        public var carrier: Amazon.SellingPartner.FulfillmentOutbound.CarrierTracking?
        public var amazon: Amazon.SellingPartner.FulfillmentOutbound.AmazonTracking?
        @Named("dropOffLocation")
        public var dropOffLocation: Amazon.SellingPartner.FulfillmentOutbound.OrderDropOffLocation?
        @Named("proofOfDelivery")
        public var proofOfDelivery: Amazon.SellingPartner.FulfillmentOutbound.ProofOfDelivery?

        public init(
            carrier: Amazon.SellingPartner.FulfillmentOutbound.CarrierTracking? = nil,
            amazon: Amazon.SellingPartner.FulfillmentOutbound.AmazonTracking? = nil,
            dropOffLocation: Amazon.SellingPartner.FulfillmentOutbound.OrderDropOffLocation? = nil,
            proofOfDelivery: Amazon.SellingPartner.FulfillmentOutbound.ProofOfDelivery? = nil
        ) {
            self.carrier = carrier
            self.amazon = amazon
            self.dropOffLocation = dropOffLocation
            self.proofOfDelivery = proofOfDelivery
        }
    }
}
