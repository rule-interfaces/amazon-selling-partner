public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MeasurementData: Hashable, Sendable, JSON.Coded {
        public var weight: Amazon.SellingPartner.WarehousingAndDistribution.PackageWeight
        public var dimensions: Amazon.SellingPartner.WarehousingAndDistribution.PackageDimensions?
        public var volume: Amazon.SellingPartner.WarehousingAndDistribution.PackageVolume?

        public init(
            weight: Amazon.SellingPartner.WarehousingAndDistribution.PackageWeight,
            dimensions: Amazon.SellingPartner.WarehousingAndDistribution.PackageDimensions? = nil,
            volume: Amazon.SellingPartner.WarehousingAndDistribution.PackageVolume? = nil
        ) {
            self.weight = weight
            self.dimensions = dimensions
            self.volume = volume
        }
    }
}
