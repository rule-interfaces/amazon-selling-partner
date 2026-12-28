import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SkuQuantity: Hashable, Sendable, JSON.Coded {
        @Named("expectedQuantity")
        public var expectedQuantity: Amazon.SellingPartner.WarehousingAndDistribution.InventoryQuantity
        public var sku: String
        @Named("receivedQuantity")
        public var receivedQuantity: Amazon.SellingPartner.WarehousingAndDistribution.InventoryQuantity?

        public init(
            expectedQuantity: Amazon.SellingPartner.WarehousingAndDistribution.InventoryQuantity,
            sku: String,
            receivedQuantity: Amazon.SellingPartner.WarehousingAndDistribution.InventoryQuantity? = nil
        ) {
            self.expectedQuantity = expectedQuantity
            self.sku = sku
            self.receivedQuantity = receivedQuantity
        }
    }
}
