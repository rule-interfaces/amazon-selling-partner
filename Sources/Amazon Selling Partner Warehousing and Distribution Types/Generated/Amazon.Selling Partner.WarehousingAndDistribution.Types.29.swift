import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SkuQuantity: Hashable, Sendable, JSON.Coded {
        @Named("expectedQuantity")
        public var expectedQuantity: Amazon.`Selling Partner`.WarehousingAndDistribution.InventoryQuantity
        public var sku: String
        @Named("receivedQuantity")
        public var receivedQuantity: Amazon.`Selling Partner`.WarehousingAndDistribution.InventoryQuantity?

        public init(
            expectedQuantity: Amazon.`Selling Partner`.WarehousingAndDistribution.InventoryQuantity,
            sku: String,
            receivedQuantity: Amazon.`Selling Partner`.WarehousingAndDistribution.InventoryQuantity? = nil
        ) {
            self.expectedQuantity = expectedQuantity
            self.sku = sku
            self.receivedQuantity = receivedQuantity
        }
    }
}
