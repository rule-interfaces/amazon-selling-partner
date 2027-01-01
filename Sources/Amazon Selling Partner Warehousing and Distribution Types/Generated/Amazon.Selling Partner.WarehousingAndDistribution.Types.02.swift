import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DistributionPackageQuantity: Hashable, Sendable, JSON.Coded {
        public var count: Int32
        @Named("distributionPackage")
        public var distributionPackage: Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionPackage

        public init(count: Int32, distributionPackage: Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionPackage) {
            self.count = count
            self.distributionPackage = distributionPackage
        }
    }
}
