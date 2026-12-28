import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderProceeds: Hashable, Sendable, JSON.Coded {
        @Named("grandTotal")
        public var grandTotal: Amazon.SellingPartner.Orders.Money?
        public var breakdowns: [Amazon.SellingPartner.Orders.OrderProceedsBreakdown]?

        public init(grandTotal: Amazon.SellingPartner.Orders.Money? = nil, breakdowns: [Amazon.SellingPartner.Orders.OrderProceedsBreakdown]? = nil) {
            self.grandTotal = grandTotal
            self.breakdowns = breakdowns
        }
    }
}
