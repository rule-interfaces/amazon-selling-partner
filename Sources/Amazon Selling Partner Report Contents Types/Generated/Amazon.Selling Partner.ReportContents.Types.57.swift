import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SellingPartnerSearchCatalogPerformanceSearchCatalogPerformanceImpressionData: Hashable, Sendable, JSON.Coded {
        @Named("impressionCount")
        public var impressionCount: Int64
        @Named("impressionMedianPrice")
        public var impressionMedianPrice: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchCatalogPerformanceCurrencyAmount
        @Named("sameDayShippingImpressionCount")
        public var sameDayShippingImpressionCount: Int64
        @Named("oneDayShippingImpressionCount")
        public var oneDayShippingImpressionCount: Int64
        @Named("twoDayShippingImpressionCount")
        public var twoDayShippingImpressionCount: Int64

        public init(
            impressionCount: Int64,
            impressionMedianPrice: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchCatalogPerformanceCurrencyAmount,
            sameDayShippingImpressionCount: Int64,
            oneDayShippingImpressionCount: Int64,
            twoDayShippingImpressionCount: Int64
        ) {
            self.impressionCount = impressionCount
            self.impressionMedianPrice = impressionMedianPrice
            self.sameDayShippingImpressionCount = sameDayShippingImpressionCount
            self.oneDayShippingImpressionCount = oneDayShippingImpressionCount
            self.twoDayShippingImpressionCount = twoDayShippingImpressionCount
        }
    }
}
