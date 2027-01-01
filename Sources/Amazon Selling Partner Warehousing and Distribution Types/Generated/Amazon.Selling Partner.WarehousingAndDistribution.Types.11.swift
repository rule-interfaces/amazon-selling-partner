import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentListing: Hashable, Sendable, JSON.Coded {
        @Named("nextToken")
        public var nextToken: String?
        public var shipments: [Amazon.`Selling Partner`.WarehousingAndDistribution.InboundShipmentSummary]?

        public init(nextToken: String? = nil, shipments: [Amazon.`Selling Partner`.WarehousingAndDistribution.InboundShipmentSummary]? = nil) {
            self.nextToken = nextToken
            self.shipments = shipments
        }
    }
}
