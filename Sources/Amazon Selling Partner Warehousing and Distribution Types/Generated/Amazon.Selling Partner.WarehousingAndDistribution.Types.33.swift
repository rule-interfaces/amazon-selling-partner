import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InventorySummary: Hashable, Sendable, JSON.Coded {
        public var sku: String
        @Named("expirationDetails")
        public var expirationDetails: [Amazon.`Selling Partner`.WarehousingAndDistribution.ExpirationDetails]?
        @Named("inventoryDetails")
        public var inventoryDetails: Amazon.`Selling Partner`.WarehousingAndDistribution.InventoryDetails?
        @Named("totalInboundQuantity")
        public var totalInboundQuantity: Int64?
        @Named("totalOnhandQuantity")
        public var totalOnhandQuantity: Int64?

        public init(
            sku: String,
            expirationDetails: [Amazon.`Selling Partner`.WarehousingAndDistribution.ExpirationDetails]? = nil,
            inventoryDetails: Amazon.`Selling Partner`.WarehousingAndDistribution.InventoryDetails? = nil,
            totalInboundQuantity: Int64? = nil,
            totalOnhandQuantity: Int64? = nil
        ) {
            self.sku = sku
            self.expirationDetails = expirationDetails
            self.inventoryDetails = inventoryDetails
            self.totalInboundQuantity = totalInboundQuantity
            self.totalOnhandQuantity = totalOnhandQuantity
        }
    }
}
