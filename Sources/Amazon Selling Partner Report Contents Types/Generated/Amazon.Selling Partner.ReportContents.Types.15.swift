public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VendorForecasting: Hashable, Sendable, JSON.Coded {
        @Named("reportSpecification")
        public var reportSpecification: Amazon.`Selling Partner`.ReportContents.VendorForecasting.ReportSpecification
        @Named("forecastByAsin")
        public var forecastByAsin: [Amazon.`Selling Partner`.ReportContents.VendorForecastingForecastByAsin]

        public init(
            reportSpecification: Amazon.`Selling Partner`.ReportContents.VendorForecasting.ReportSpecification,
            forecastByAsin: [Amazon.`Selling Partner`.ReportContents.VendorForecastingForecastByAsin]
        ) {
            self.reportSpecification = reportSpecification
            self.forecastByAsin = forecastByAsin
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.VendorForecasting.ReportSpecification.ReportType {
    public var description: String { rawValue }
}

extension Amazon.`Selling Partner`.ReportContents.VendorForecasting.ReportSpecification.ReportOptions.SellingProgram {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RETAIL": .retail
            case "FRESH": .fresh
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .retail: "RETAIL"
        case .fresh: "FRESH"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.VendorForecasting.ReportSpecification.ReportOptions {
    public enum SellingProgram: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case retail
        case fresh
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.VendorForecasting.ReportSpecification {
    public enum ReportType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case getVendorForecastingReport = "GET_VENDOR_FORECASTING_REPORT"
    }
}

extension Amazon.`Selling Partner`.ReportContents.VendorForecasting.ReportSpecification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportOptions: Hashable, Sendable, JSON.Coded {
        @Named("sellingProgram")
        public var sellingProgram: Amazon.`Selling Partner`.ReportContents.VendorForecasting.ReportSpecification.ReportOptions.SellingProgram

        public init(sellingProgram: Amazon.`Selling Partner`.ReportContents.VendorForecasting.ReportSpecification.ReportOptions.SellingProgram) {
            self.sellingProgram = sellingProgram
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.VendorForecasting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportSpecification: Hashable, Sendable, JSON.Coded {
        @Named("reportType")
        public let reportType: Amazon.`Selling Partner`.ReportContents.VendorForecasting.ReportSpecification.ReportType
        @Named("reportOptions")
        public var reportOptions: Amazon.`Selling Partner`.ReportContents.VendorForecasting.ReportSpecification.ReportOptions
        @Named("lastUpdatedDate")
        public var lastUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("marketplaceIds")
        public var marketplaceIds: [String]

        public init(
            reportOptions: Amazon.`Selling Partner`.ReportContents.VendorForecasting.ReportSpecification.ReportOptions,
            lastUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            marketplaceIds: [String]
        ) {
            self.reportOptions = reportOptions
            self.lastUpdatedDate = lastUpdatedDate
            self.marketplaceIds = marketplaceIds
            self.reportType = .getVendorForecastingReport
        }

        private init(
            reportType: Amazon.`Selling Partner`.ReportContents.VendorForecasting.ReportSpecification.ReportType,
            reportOptions: Amazon.`Selling Partner`.ReportContents.VendorForecasting.ReportSpecification.ReportOptions,
            lastUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            marketplaceIds: [String]
        ) {
            self.reportType = reportType
            self.reportOptions = reportOptions
            self.lastUpdatedDate = lastUpdatedDate
            self.marketplaceIds = marketplaceIds
        }
    }
}
