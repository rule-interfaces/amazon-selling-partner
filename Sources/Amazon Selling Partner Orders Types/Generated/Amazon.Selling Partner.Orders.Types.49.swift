import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemProceedsBreakdown: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var subtotal: Amazon.`Selling Partner`.Orders.Money
        @Named("detailedBreakdowns")
        public var detailedBreakdowns: [Amazon.`Selling Partner`.Orders.ItemProceedsDetailedBreakdown]?

        public init(type: String, subtotal: Amazon.`Selling Partner`.Orders.Money, detailedBreakdowns: [Amazon.`Selling Partner`.Orders.ItemProceedsDetailedBreakdown]? = nil) {
            self.type = type
            self.subtotal = subtotal
            self.detailedBreakdowns = detailedBreakdowns
        }
    }
}
