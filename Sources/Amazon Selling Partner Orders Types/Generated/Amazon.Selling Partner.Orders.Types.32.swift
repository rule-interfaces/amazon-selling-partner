public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemPromotion: Hashable, Sendable, JSON.Coded {
        public var breakdowns: [Amazon.`Selling Partner`.Orders.ItemPromotionBreakdown]?

        public init(breakdowns: [Amazon.`Selling Partner`.Orders.ItemPromotionBreakdown]? = nil) {
            self.breakdowns = breakdowns
        }
    }
}
