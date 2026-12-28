import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemProceedsBreakdown: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var subtotal: Amazon.SellingPartner.Orders.Money
        @Named("detailedBreakdowns")
        public var detailedBreakdowns: [Amazon.SellingPartner.Orders.ItemProceedsDetailedBreakdown]?

        public init(type: String, subtotal: Amazon.SellingPartner.Orders.Money, detailedBreakdowns: [Amazon.SellingPartner.Orders.ItemProceedsDetailedBreakdown]? = nil) {
            self.type = type
            self.subtotal = subtotal
            self.detailedBreakdowns = detailedBreakdowns
        }
    }
}
