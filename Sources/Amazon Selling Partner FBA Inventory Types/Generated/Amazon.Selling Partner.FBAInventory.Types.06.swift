import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FBAInventory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInventorySummariesResult: Hashable, Sendable, JSON.Coded {
        public var granularity: Amazon.`Selling Partner`.FBAInventory.Granularity
        @Named("inventorySummaries")
        public var inventorySummaries: [Amazon.`Selling Partner`.FBAInventory.InventorySummary]

        public init(granularity: Amazon.`Selling Partner`.FBAInventory.Granularity, inventorySummaries: [Amazon.`Selling Partner`.FBAInventory.InventorySummary]) {
            self.granularity = granularity
            self.inventorySummaries = inventorySummaries
        }
    }
}
