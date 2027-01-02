import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SellingPartnerSearchCatalogPerformanceSearchCatalogPerformanceClickData: Hashable, Sendable, JSON.Coded {
        @Named("clickCount")
        public var clickCount: Int64
        @Named("clickRate")
        public var clickRate: JSON.Decimal
        @Named("clickedMedianPrice")
        public var clickedMedianPrice: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchCatalogPerformanceCurrencyAmount
        @Named("sameDayShippingClickCount")
        public var sameDayShippingClickCount: Int64
        @Named("oneDayShippingClickCount")
        public var oneDayShippingClickCount: Int64
        @Named("twoDayShippingClickCount")
        public var twoDayShippingClickCount: Int64

        public init(
            clickCount: Int64,
            clickRate: JSON.Decimal,
            clickedMedianPrice: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchCatalogPerformanceCurrencyAmount,
            sameDayShippingClickCount: Int64,
            oneDayShippingClickCount: Int64,
            twoDayShippingClickCount: Int64
        ) {
            self.clickCount = clickCount
            self.clickRate = clickRate
            self.clickedMedianPrice = clickedMedianPrice
            self.sameDayShippingClickCount = sameDayShippingClickCount
            self.oneDayShippingClickCount = oneDayShippingClickCount
            self.twoDayShippingClickCount = twoDayShippingClickCount
        }
    }
}
