import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tracking: Hashable, Sendable, JSON.Coded {
        public var carrier: Amazon.`Selling Partner`.FulfillmentOutbound.CarrierTracking?
        public var amazon: Amazon.`Selling Partner`.FulfillmentOutbound.AmazonTracking?
        @Named("dropOffLocation")
        public var dropOffLocation: Amazon.`Selling Partner`.FulfillmentOutbound.OrderDropOffLocation?
        @Named("proofOfDelivery")
        public var proofOfDelivery: Amazon.`Selling Partner`.FulfillmentOutbound.ProofOfDelivery?

        public init(
            carrier: Amazon.`Selling Partner`.FulfillmentOutbound.CarrierTracking? = nil,
            amazon: Amazon.`Selling Partner`.FulfillmentOutbound.AmazonTracking? = nil,
            dropOffLocation: Amazon.`Selling Partner`.FulfillmentOutbound.OrderDropOffLocation? = nil,
            proofOfDelivery: Amazon.`Selling Partner`.FulfillmentOutbound.ProofOfDelivery? = nil
        ) {
            self.carrier = carrier
            self.amazon = amazon
            self.dropOffLocation = dropOffLocation
            self.proofOfDelivery = proofOfDelivery
        }
    }
}
