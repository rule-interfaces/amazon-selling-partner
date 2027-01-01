public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DistributionProduct: Hashable, Sendable, JSON.Coded {
        public var quantity: Int32
        public var sku: String
        public var attributes: [Amazon.`Selling Partner`.WarehousingAndDistribution.ProductAttribute]?

        public init(quantity: Int32, sku: String, attributes: [Amazon.`Selling Partner`.WarehousingAndDistribution.ProductAttribute]? = nil) {
            self.quantity = quantity
            self.sku = sku
            self.attributes = attributes
        }
    }
}
