public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarketplaceAsinPageViewMetrics: Hashable, Sendable, JSON.Coded {
        @Named("reportSpecification")
        public var reportSpecification: Amazon.`Selling Partner`.ReportContents.MarketplaceAsinPageViewMetrics.ReportSpecification
        @Named("marketplaceAsinPageViewMetrics")
        public var marketplaceAsinPageViewMetrics: [Amazon.`Selling Partner`.ReportContents.MarketplaceAsinPageViewMetricsMarketplaceAsinPageViewMetrics]

        public init(
            reportSpecification: Amazon.`Selling Partner`.ReportContents.MarketplaceAsinPageViewMetrics.ReportSpecification,
            marketplaceAsinPageViewMetrics: [Amazon.`Selling Partner`.ReportContents.MarketplaceAsinPageViewMetricsMarketplaceAsinPageViewMetrics]
        ) {
            self.reportSpecification = reportSpecification
            self.marketplaceAsinPageViewMetrics = marketplaceAsinPageViewMetrics
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.MarketplaceAsinPageViewMetrics.ReportSpecification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportOptions: Hashable, Sendable, JSON.Coded {
        @Named("productType")
        public var productType: String

        public init(productType: String) {
            self.productType = productType
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.MarketplaceAsinPageViewMetrics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportSpecification: Hashable, Sendable, JSON.Coded {
        @Named("reportType")
        public var reportType: String
        @Named("reportOptions")
        public var reportOptions: Amazon.`Selling Partner`.ReportContents.MarketplaceAsinPageViewMetrics.ReportSpecification.ReportOptions
        @Named("marketplaceIds")
        public var marketplaceIds: [String]
        @Named("dataStartTime")
        public var dataStartTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("dataEndTime")
        public var dataEndTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(
            reportType: String,
            reportOptions: Amazon.`Selling Partner`.ReportContents.MarketplaceAsinPageViewMetrics.ReportSpecification.ReportOptions,
            marketplaceIds: [String],
            dataStartTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            dataEndTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
        ) {
            self.reportType = reportType
            self.reportOptions = reportOptions
            self.marketplaceIds = marketplaceIds
            self.dataStartTime = dataStartTime
            self.dataEndTime = dataEndTime
        }
    }
}
