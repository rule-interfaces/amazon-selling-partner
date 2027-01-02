import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SellingPartnerSearchCatalogPerformanceSearchCatalogPerformancePurchaseData: Hashable, Sendable, JSON.Coded {
        @Named("purchaseCount")
        public var purchaseCount: Int64
        @Named("searchTrafficSales")
        public var searchTrafficSales: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchCatalogPerformanceCurrencyAmount
        @Named("conversionRate")
        public var conversionRate: JSON.Decimal
        @Named("purchaseMedianPrice")
        public var purchaseMedianPrice: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchCatalogPerformanceCurrencyAmount
        @Named("sameDayShippingPurchaseCount")
        public var sameDayShippingPurchaseCount: Int64
        @Named("oneDayShippingPurchaseCount")
        public var oneDayShippingPurchaseCount: Int64
        @Named("twoDayShippingPurchaseCount")
        public var twoDayShippingPurchaseCount: Int64

        public init(
            purchaseCount: Int64,
            searchTrafficSales: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchCatalogPerformanceCurrencyAmount,
            conversionRate: JSON.Decimal,
            purchaseMedianPrice: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchCatalogPerformanceCurrencyAmount,
            sameDayShippingPurchaseCount: Int64,
            oneDayShippingPurchaseCount: Int64,
            twoDayShippingPurchaseCount: Int64
        ) {
            self.purchaseCount = purchaseCount
            self.searchTrafficSales = searchTrafficSales
            self.conversionRate = conversionRate
            self.purchaseMedianPrice = purchaseMedianPrice
            self.sameDayShippingPurchaseCount = sameDayShippingPurchaseCount
            self.oneDayShippingPurchaseCount = oneDayShippingPurchaseCount
            self.twoDayShippingPurchaseCount = twoDayShippingPurchaseCount
        }
    }
}
