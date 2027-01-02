import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SellerSalesAndTrafficSalesByAsin: Hashable, Sendable, JSON.Coded {
        @Named("unitsOrdered")
        public var unitsOrdered: Int64
        @Named("orderedProductSales")
        public var orderedProductSales: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTrafficAmount
        @Named("totalOrderItems")
        public var totalOrderItems: Int64
        @Named("unitsOrderedB2B")
        public var unitsOrderedB2B: Int64?
        @Named("orderedProductSalesB2B")
        public var orderedProductSalesB2B: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTrafficAmount?
        @Named("totalOrderItemsB2B")
        public var totalOrderItemsB2B: Int64?

        public init(
            unitsOrdered: Int64,
            orderedProductSales: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTrafficAmount,
            totalOrderItems: Int64,
            unitsOrderedB2B: Int64? = nil,
            orderedProductSalesB2B: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTrafficAmount? = nil,
            totalOrderItemsB2B: Int64? = nil
        ) {
            self.unitsOrdered = unitsOrdered
            self.orderedProductSales = orderedProductSales
            self.totalOrderItems = totalOrderItems
            self.unitsOrderedB2B = unitsOrderedB2B
            self.orderedProductSalesB2B = orderedProductSalesB2B
            self.totalOrderItemsB2B = totalOrderItemsB2B
        }
    }
}
