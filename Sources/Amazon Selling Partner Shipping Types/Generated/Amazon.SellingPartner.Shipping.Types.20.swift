import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateShipmentResult: Hashable, Sendable, JSON.Coded {
        @Named("shipmentId")
        public var shipmentId: String
        @Named("eligibleRates")
        public var eligibleRates: [Amazon.SellingPartner.Shipping.Rate]

        public init(shipmentId: String, eligibleRates: [Amazon.SellingPartner.Shipping.Rate]) {
            self.shipmentId = shipmentId
            self.eligibleRates = eligibleRates
        }
    }
}
