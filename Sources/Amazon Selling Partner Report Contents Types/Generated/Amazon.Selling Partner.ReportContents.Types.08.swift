public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SellerSalesAndTraffic: Hashable, Sendable, JSON.Coded {
        @Named("reportSpecification")
        public var reportSpecification: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTraffic.ReportSpecification
        @Named("salesAndTrafficByDate")
        public var salesAndTrafficByDate: [Amazon.`Selling Partner`.ReportContents.SellerSalesAndTrafficSalesAndTrafficByDate]
        @Named("salesAndTrafficByAsin")
        public var salesAndTrafficByAsin: [Amazon.`Selling Partner`.ReportContents.SellerSalesAndTrafficSalesAndTrafficByAsin]

        public init(
            reportSpecification: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTraffic.ReportSpecification,
            salesAndTrafficByDate: [Amazon.`Selling Partner`.ReportContents.SellerSalesAndTrafficSalesAndTrafficByDate],
            salesAndTrafficByAsin: [Amazon.`Selling Partner`.ReportContents.SellerSalesAndTrafficSalesAndTrafficByAsin]
        ) {
            self.reportSpecification = reportSpecification
            self.salesAndTrafficByDate = salesAndTrafficByDate
            self.salesAndTrafficByAsin = salesAndTrafficByAsin
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.SellerSalesAndTraffic.ReportSpecification.ReportType {
    public var description: String { rawValue }
}

extension Amazon.`Selling Partner`.ReportContents.SellerSalesAndTraffic.ReportSpecification.ReportOptions.DateGranularity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DAY": .day
            case "WEEK": .week
            case "MONTH": .month
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .day: "DAY"
        case .week: "WEEK"
        case .month: "MONTH"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.SellerSalesAndTraffic.ReportSpecification.ReportOptions.AsinGranularity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PARENT": .parent
            case "CHILD": .child
            case "SKU": .sku
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .parent: "PARENT"
        case .child: "CHILD"
        case .sku: "SKU"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.SellerSalesAndTraffic.ReportSpecification.ReportOptions {
    public enum DateGranularity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case week
        case month
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.SellerSalesAndTraffic.ReportSpecification.ReportOptions {
    public enum AsinGranularity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case parent
        case child
        case sku
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.SellerSalesAndTraffic.ReportSpecification {
    public enum ReportType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case getSalesAndTrafficReport = "GET_SALES_AND_TRAFFIC_REPORT"
    }
}

extension Amazon.`Selling Partner`.ReportContents.SellerSalesAndTraffic.ReportSpecification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportOptions: Hashable, Sendable, JSON.Coded {
        @Named("dateGranularity")
        public var dateGranularity: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTraffic.ReportSpecification.ReportOptions.DateGranularity?
        @Named("asinGranularity")
        public var asinGranularity: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTraffic.ReportSpecification.ReportOptions.AsinGranularity?

        public init(
            dateGranularity: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTraffic.ReportSpecification.ReportOptions.DateGranularity? = nil,
            asinGranularity: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTraffic.ReportSpecification.ReportOptions.AsinGranularity? = nil
        ) {
            self.dateGranularity = dateGranularity
            self.asinGranularity = asinGranularity
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.SellerSalesAndTraffic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportSpecification: Hashable, Sendable, JSON.Coded {
        @Named("reportType")
        public let reportType: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTraffic.ReportSpecification.ReportType
        @Named("reportOptions")
        public var reportOptions: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTraffic.ReportSpecification.ReportOptions
        @Named("dataStartTime")
        public var dataStartTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("dataEndTime")
        public var dataEndTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("marketplaceIds")
        public var marketplaceIds: [String]

        public init(
            reportOptions: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTraffic.ReportSpecification.ReportOptions,
            dataStartTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            dataEndTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            marketplaceIds: [String]
        ) {
            self.reportOptions = reportOptions
            self.dataStartTime = dataStartTime
            self.dataEndTime = dataEndTime
            self.marketplaceIds = marketplaceIds
            self.reportType = .getSalesAndTrafficReport
        }

        private init(
            reportType: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTraffic.ReportSpecification.ReportType,
            reportOptions: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTraffic.ReportSpecification.ReportOptions,
            dataStartTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            dataEndTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            marketplaceIds: [String]
        ) {
            self.reportType = reportType
            self.reportOptions = reportOptions
            self.dataStartTime = dataStartTime
            self.dataEndTime = dataEndTime
            self.marketplaceIds = marketplaceIds
        }
    }
}
