import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DestinationDetails: Hashable, Sendable, JSON.Coded {
        @Named("destinationAddress")
        public var destinationAddress: Amazon.`Selling Partner`.WarehousingAndDistribution.Address?
        @Named("destinationRegion")
        public var destinationRegion: String?
        @Named("shipmentId")
        public var shipmentId: String?

        public init(destinationAddress: Amazon.`Selling Partner`.WarehousingAndDistribution.Address? = nil, destinationRegion: String? = nil, shipmentId: String? = nil) {
            self.destinationAddress = destinationAddress
            self.destinationRegion = destinationRegion
            self.shipmentId = shipmentId
        }
    }
}
