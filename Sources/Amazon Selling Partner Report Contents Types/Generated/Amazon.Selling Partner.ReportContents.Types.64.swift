import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SellingPartnerSearchQueryPerformanceSearchQueryPerformanceCartAddData: Hashable, Sendable, JSON.Coded {
        @Named("totalCartAddCount")
        public var totalCartAddCount: Int64
        @Named("totalCartAddRate")
        public var totalCartAddRate: JSON.Decimal
        @Named("asinCartAddCount")
        public var asinCartAddCount: Int64
        @Named("asinCartAddShare")
        public var asinCartAddShare: JSON.Decimal
        @Named("totalMedianCartAddPrice")
        public var totalMedianCartAddPrice: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformanceCurrencyAmount
        @Named("asinMedianCartAddPrice")
        public var asinMedianCartAddPrice: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformanceCurrencyAmount
        @Named("totalSameDayShippingCartAddCount")
        public var totalSameDayShippingCartAddCount: Int64
        @Named("totalOneDayShippingCartAddCount")
        public var totalOneDayShippingCartAddCount: Int64
        @Named("totalTwoDayShippingCartAddCount")
        public var totalTwoDayShippingCartAddCount: Int64

        public init(
            totalCartAddCount: Int64,
            totalCartAddRate: JSON.Decimal,
            asinCartAddCount: Int64,
            asinCartAddShare: JSON.Decimal,
            totalMedianCartAddPrice: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformanceCurrencyAmount,
            asinMedianCartAddPrice: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformanceCurrencyAmount,
            totalSameDayShippingCartAddCount: Int64,
            totalOneDayShippingCartAddCount: Int64,
            totalTwoDayShippingCartAddCount: Int64
        ) {
            self.totalCartAddCount = totalCartAddCount
            self.totalCartAddRate = totalCartAddRate
            self.asinCartAddCount = asinCartAddCount
            self.asinCartAddShare = asinCartAddShare
            self.totalMedianCartAddPrice = totalMedianCartAddPrice
            self.asinMedianCartAddPrice = asinMedianCartAddPrice
            self.totalSameDayShippingCartAddCount = totalSameDayShippingCartAddCount
            self.totalOneDayShippingCartAddCount = totalOneDayShippingCartAddCount
            self.totalTwoDayShippingCartAddCount = totalTwoDayShippingCartAddCount
        }
    }
}
