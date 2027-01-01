public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MeasurementData: Hashable, Sendable, JSON.Coded {
        public var weight: Amazon.`Selling Partner`.WarehousingAndDistribution.PackageWeight
        public var dimensions: Amazon.`Selling Partner`.WarehousingAndDistribution.PackageDimensions?
        public var volume: Amazon.`Selling Partner`.WarehousingAndDistribution.PackageVolume?

        public init(
            weight: Amazon.`Selling Partner`.WarehousingAndDistribution.PackageWeight,
            dimensions: Amazon.`Selling Partner`.WarehousingAndDistribution.PackageDimensions? = nil,
            volume: Amazon.`Selling Partner`.WarehousingAndDistribution.PackageVolume? = nil
        ) {
            self.weight = weight
            self.dimensions = dimensions
            self.volume = volume
        }
    }
}
