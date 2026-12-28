import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemProceeds: Hashable, Sendable, JSON.Coded {
        @Named("proceedsTotal")
        public var proceedsTotal: Amazon.SellingPartner.Orders.Money?
        public var breakdowns: [Amazon.SellingPartner.Orders.ItemProceedsBreakdown]?

        public init(proceedsTotal: Amazon.SellingPartner.Orders.Money? = nil, breakdowns: [Amazon.SellingPartner.Orders.ItemProceedsBreakdown]? = nil) {
            self.proceedsTotal = proceedsTotal
            self.breakdowns = breakdowns
        }
    }
}
