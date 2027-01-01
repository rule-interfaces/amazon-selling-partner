public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Replenishment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscountFunding: Hashable, Sendable, JSON.Coded {
        public var percentage: [Double]?

        public init(percentage: [Double]? = nil) {
            self.percentage = percentage
        }
    }
}
