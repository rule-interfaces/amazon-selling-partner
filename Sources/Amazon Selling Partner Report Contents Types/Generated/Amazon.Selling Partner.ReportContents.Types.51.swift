import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromotionDetailsByProduct: Hashable, Sendable, JSON.Coded {
        public var asin: String
        @Named("productName")
        public var productName: String
        @Named("productUnitsSold")
        public var productUnitsSold: Int64
        @Named("productRevenue")
        public var productRevenue: JSON.Decimal
        @Named("productRevenueCurrencyCode")
        public var productRevenueCurrencyCode: String
        @Named("productGlanceViews")
        public var productGlanceViews: Int64?
        @Named("productAmountSpent")
        public var productAmountSpent: JSON.Decimal?
        @Named("productAmountSpentCurrencyCode")
        public var productAmountSpentCurrencyCode: String?

        public init(
            asin: String,
            productName: String,
            productUnitsSold: Int64,
            productRevenue: JSON.Decimal,
            productRevenueCurrencyCode: String,
            productGlanceViews: Int64? = nil,
            productAmountSpent: JSON.Decimal? = nil,
            productAmountSpentCurrencyCode: String? = nil
        ) {
            self.asin = asin
            self.productName = productName
            self.productUnitsSold = productUnitsSold
            self.productRevenue = productRevenue
            self.productRevenueCurrencyCode = productRevenueCurrencyCode
            self.productGlanceViews = productGlanceViews
            self.productAmountSpent = productAmountSpent
            self.productAmountSpentCurrencyCode = productAmountSpentCurrencyCode
        }
    }
}
