import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrdersList: Hashable, Sendable, JSON.Coded {
        @Named("Orders")
        public var orders: [Amazon.`Selling Partner`.OrdersV0.Order]
        @Named("NextToken")
        public var nextToken: String?
        @Named("LastUpdatedBefore")
        public var lastUpdatedBefore: String?
        @Named("CreatedBefore")
        public var createdBefore: String?

        public init(orders: [Amazon.`Selling Partner`.OrdersV0.Order], nextToken: String? = nil, lastUpdatedBefore: String? = nil, createdBefore: String? = nil) {
            self.orders = orders
            self.nextToken = nextToken
            self.lastUpdatedBefore = lastUpdatedBefore
            self.createdBefore = createdBefore
        }
    }
}
