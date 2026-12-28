import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InventorySummary: Hashable, Sendable, JSON.Coded {
        public var sku: String
        @Named("expirationDetails")
        public var expirationDetails: [Amazon.SellingPartner.WarehousingAndDistribution.ExpirationDetails]?
        @Named("inventoryDetails")
        public var inventoryDetails: Amazon.SellingPartner.WarehousingAndDistribution.InventoryDetails?
        @Named("totalInboundQuantity")
        public var totalInboundQuantity: Int64?
        @Named("totalOnhandQuantity")
        public var totalOnhandQuantity: Int64?

        public init(
            sku: String,
            expirationDetails: [Amazon.SellingPartner.WarehousingAndDistribution.ExpirationDetails]? = nil,
            inventoryDetails: Amazon.SellingPartner.WarehousingAndDistribution.InventoryDetails? = nil,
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
