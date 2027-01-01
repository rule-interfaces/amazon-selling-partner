public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DistributionPackageContents: Hashable, Sendable, JSON.Coded {
        public var packages: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionPackageQuantity]?
        public var products: [Amazon.`Selling Partner`.WarehousingAndDistribution.ProductQuantity]?

        public init(
            packages: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionPackageQuantity]? = nil,
            products: [Amazon.`Selling Partner`.WarehousingAndDistribution.ProductQuantity]? = nil
        ) {
            self.packages = packages
            self.products = products
        }
    }
}
