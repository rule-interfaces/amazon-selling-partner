import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateShipmentResult: Hashable, Sendable, JSON.Coded {
        @Named("shipmentId")
        public var shipmentId: String
        @Named("eligibleRates")
        public var eligibleRates: [Amazon.`Selling Partner`.Shipping.Rate]

        public init(shipmentId: String, eligibleRates: [Amazon.`Selling Partner`.Shipping.Rate]) {
            self.shipmentId = shipmentId
            self.eligibleRates = eligibleRates
        }
    }
}
