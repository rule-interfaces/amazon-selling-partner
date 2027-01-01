import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemProceeds: Hashable, Sendable, JSON.Coded {
        @Named("proceedsTotal")
        public var proceedsTotal: Amazon.`Selling Partner`.Orders.Money?
        public var breakdowns: [Amazon.`Selling Partner`.Orders.ItemProceedsBreakdown]?

        public init(proceedsTotal: Amazon.`Selling Partner`.Orders.Money? = nil, breakdowns: [Amazon.`Selling Partner`.Orders.ItemProceedsBreakdown]? = nil) {
            self.proceedsTotal = proceedsTotal
            self.breakdowns = breakdowns
        }
    }
}
