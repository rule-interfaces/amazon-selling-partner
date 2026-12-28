import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentListing: Hashable, Sendable, JSON.Coded {
        @Named("nextToken")
        public var nextToken: String?
        public var shipments: [Amazon.SellingPartner.WarehousingAndDistribution.InboundShipmentSummary]?

        public init(nextToken: String? = nil, shipments: [Amazon.SellingPartner.WarehousingAndDistribution.InboundShipmentSummary]? = nil) {
            self.nextToken = nextToken
            self.shipments = shipments
        }
    }
}
