import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderProceeds: Hashable, Sendable, JSON.Coded {
        @Named("grandTotal")
        public var grandTotal: Amazon.`Selling Partner`.Orders.Money?
        public var breakdowns: [Amazon.`Selling Partner`.Orders.OrderProceedsBreakdown]?

        public init(grandTotal: Amazon.`Selling Partner`.Orders.Money? = nil, breakdowns: [Amazon.`Selling Partner`.Orders.OrderProceedsBreakdown]? = nil) {
            self.grandTotal = grandTotal
            self.breakdowns = breakdowns
        }
    }
}
