import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SellingPartnerSearchQueryPerformanceSearchQueryPerformanceClickData: Hashable, Sendable, JSON.Coded {
        @Named("totalClickCount")
        public var totalClickCount: Int64
        @Named("totalClickRate")
        public var totalClickRate: JSON.Decimal
        @Named("asinClickCount")
        public var asinClickCount: Int64
        @Named("asinClickShare")
        public var asinClickShare: JSON.Decimal
        @Named("totalMedianClickPrice")
        public var totalMedianClickPrice: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformanceCurrencyAmount
        @Named("asinMedianClickPrice")
        public var asinMedianClickPrice: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformanceCurrencyAmount
        @Named("totalSameDayShippingClickCount")
        public var totalSameDayShippingClickCount: Int64
        @Named("totalOneDayShippingClickCount")
        public var totalOneDayShippingClickCount: Int64
        @Named("totalTwoDayShippingClickCount")
        public var totalTwoDayShippingClickCount: Int64

        public init(
            totalClickCount: Int64,
            totalClickRate: JSON.Decimal,
            asinClickCount: Int64,
            asinClickShare: JSON.Decimal,
            totalMedianClickPrice: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformanceCurrencyAmount,
            asinMedianClickPrice: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformanceCurrencyAmount,
            totalSameDayShippingClickCount: Int64,
            totalOneDayShippingClickCount: Int64,
            totalTwoDayShippingClickCount: Int64
        ) {
            self.totalClickCount = totalClickCount
            self.totalClickRate = totalClickRate
            self.asinClickCount = asinClickCount
            self.asinClickShare = asinClickShare
            self.totalMedianClickPrice = totalMedianClickPrice
            self.asinMedianClickPrice = asinMedianClickPrice
            self.totalSameDayShippingClickCount = totalSameDayShippingClickCount
            self.totalOneDayShippingClickCount = totalOneDayShippingClickCount
            self.totalTwoDayShippingClickCount = totalTwoDayShippingClickCount
        }
    }
}
