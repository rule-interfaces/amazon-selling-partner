import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InventoryListing: Hashable, Sendable, JSON.Coded {
        public var inventory: [Amazon.`Selling Partner`.WarehousingAndDistribution.InventorySummary]
        @Named("nextToken")
        public var nextToken: String?

        public init(inventory: [Amazon.`Selling Partner`.WarehousingAndDistribution.InventorySummary], nextToken: String? = nil) {
            self.inventory = inventory
            self.nextToken = nextToken
        }
    }
}
