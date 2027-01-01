import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplenishmentOrderListing: Hashable, Sendable, JSON.Coded {
        @Named("nextToken")
        public var nextToken: String?
        public var orders: [Amazon.`Selling Partner`.WarehousingAndDistribution.ReplenishmentOrder]?

        public init(nextToken: String? = nil, orders: [Amazon.`Selling Partner`.WarehousingAndDistribution.ReplenishmentOrder]? = nil) {
            self.nextToken = nextToken
            self.orders = orders
        }
    }
}
