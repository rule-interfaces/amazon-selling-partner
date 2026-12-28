public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DistributionPackageContents: Hashable, Sendable, JSON.Coded {
        public var packages: [Amazon.SellingPartner.WarehousingAndDistribution.DistributionPackageQuantity]?
        public var products: [Amazon.SellingPartner.WarehousingAndDistribution.ProductQuantity]?

        public init(
            packages: [Amazon.SellingPartner.WarehousingAndDistribution.DistributionPackageQuantity]? = nil,
            products: [Amazon.SellingPartner.WarehousingAndDistribution.ProductQuantity]? = nil
        ) {
            self.packages = packages
            self.products = products
        }
    }
}
