import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SellerSalesAndTrafficSalesByDate: Hashable, Sendable, JSON.Coded {
        @Named("orderedProductSales")
        public var orderedProductSales: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTrafficAmount
        @Named("unitsOrdered")
        public var unitsOrdered: Int64
        @Named("totalOrderItems")
        public var totalOrderItems: Int64
        @Named("averageSalesPerOrderItem")
        public var averageSalesPerOrderItem: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTrafficAmount
        @Named("averageUnitsPerOrderItem")
        public var averageUnitsPerOrderItem: JSON.Decimal
        @Named("averageSellingPrice")
        public var averageSellingPrice: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTrafficAmount
        @Named("unitsRefunded")
        public var unitsRefunded: Int64
        @Named("refundRate")
        public var refundRate: JSON.Decimal
        @Named("claimsGranted")
        public var claimsGranted: Int64
        @Named("claimsAmount")
        public var claimsAmount: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTrafficAmount
        @Named("shippedProductSales")
        public var shippedProductSales: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTrafficAmount
        @Named("unitsShipped")
        public var unitsShipped: Int64
        @Named("ordersShipped")
        public var ordersShipped: Int64
        @Named("orderedProductSalesB2B")
        public var orderedProductSalesB2B: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTrafficAmount?
        @Named("unitsOrderedB2B")
        public var unitsOrderedB2B: Int64?
        @Named("totalOrderItemsB2B")
        public var totalOrderItemsB2B: Int64?
        @Named("averageSalesPerOrderItemB2B")
        public var averageSalesPerOrderItemB2B: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTrafficAmount?
        @Named("averageUnitsPerOrderItemB2B")
        public var averageUnitsPerOrderItemB2B: JSON.Decimal?
        @Named("averageSellingPriceB2B")
        public var averageSellingPriceB2B: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTrafficAmount?

        public init(
            orderedProductSales: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTrafficAmount,
            unitsOrdered: Int64,
            totalOrderItems: Int64,
            averageSalesPerOrderItem: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTrafficAmount,
            averageUnitsPerOrderItem: JSON.Decimal,
            averageSellingPrice: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTrafficAmount,
            unitsRefunded: Int64,
            refundRate: JSON.Decimal,
            claimsGranted: Int64,
            claimsAmount: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTrafficAmount,
            shippedProductSales: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTrafficAmount,
            unitsShipped: Int64,
            ordersShipped: Int64,
            orderedProductSalesB2B: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTrafficAmount? = nil,
            unitsOrderedB2B: Int64? = nil,
            totalOrderItemsB2B: Int64? = nil,
            averageSalesPerOrderItemB2B: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTrafficAmount? = nil,
            averageUnitsPerOrderItemB2B: JSON.Decimal? = nil,
            averageSellingPriceB2B: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTrafficAmount? = nil
        ) {
            self.orderedProductSales = orderedProductSales
            self.unitsOrdered = unitsOrdered
            self.totalOrderItems = totalOrderItems
            self.averageSalesPerOrderItem = averageSalesPerOrderItem
            self.averageUnitsPerOrderItem = averageUnitsPerOrderItem
            self.averageSellingPrice = averageSellingPrice
            self.unitsRefunded = unitsRefunded
            self.refundRate = refundRate
            self.claimsGranted = claimsGranted
            self.claimsAmount = claimsAmount
            self.shippedProductSales = shippedProductSales
            self.unitsShipped = unitsShipped
            self.ordersShipped = ordersShipped
            self.orderedProductSalesB2B = orderedProductSalesB2B
            self.unitsOrderedB2B = unitsOrderedB2B
            self.totalOrderItemsB2B = totalOrderItemsB2B
            self.averageSalesPerOrderItemB2B = averageSalesPerOrderItemB2B
            self.averageUnitsPerOrderItemB2B = averageUnitsPerOrderItemB2B
            self.averageSellingPriceB2B = averageSellingPriceB2B
        }
    }
}
