import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FBAInventory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInventorySummariesResult: Hashable, Sendable, JSON.Coded {
        public var granularity: Amazon.SellingPartner.FBAInventory.Granularity
        @Named("inventorySummaries")
        public var inventorySummaries: [Amazon.SellingPartner.FBAInventory.InventorySummary]

        public init(granularity: Amazon.SellingPartner.FBAInventory.Granularity, inventorySummaries: [Amazon.SellingPartner.FBAInventory.InventorySummary]) {
            self.granularity = granularity
            self.inventorySummaries = inventorySummaries
        }
    }
}
