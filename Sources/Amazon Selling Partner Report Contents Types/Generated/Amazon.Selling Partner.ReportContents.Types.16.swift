public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VendorInventory: Hashable, Sendable, JSON.Coded {
        @Named("reportSpecification")
        public var reportSpecification: Amazon.`Selling Partner`.ReportContents.VendorInventory.ReportSpecification
        @Named("inventoryAggregate")
        public var inventoryAggregate: [Amazon.`Selling Partner`.ReportContents.VendorInventoryInventoryAggregate]
        @Named("inventoryByAsin")
        public var inventoryByAsin: [Amazon.`Selling Partner`.ReportContents.VendorInventoryInventoryByAsin]

        public init(
            reportSpecification: Amazon.`Selling Partner`.ReportContents.VendorInventory.ReportSpecification,
            inventoryAggregate: [Amazon.`Selling Partner`.ReportContents.VendorInventoryInventoryAggregate],
            inventoryByAsin: [Amazon.`Selling Partner`.ReportContents.VendorInventoryInventoryByAsin]
        ) {
            self.reportSpecification = reportSpecification
            self.inventoryAggregate = inventoryAggregate
            self.inventoryByAsin = inventoryByAsin
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.VendorInventory.ReportSpecification.ReportType {
    public var description: String { rawValue }
}

extension Amazon.`Selling Partner`.ReportContents.VendorInventory.ReportSpecification.ReportOptions.DistributorView {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MANUFACTURING": .manufacturing
            case "SOURCING": .sourcing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .manufacturing: "MANUFACTURING"
        case .sourcing: "SOURCING"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.VendorInventory.ReportSpecification.ReportOptions.ReportPeriod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DAY": .day
            case "WEEK": .week
            case "MONTH": .month
            case "QUARTER": .quarter
            case "YEAR": .year
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .day: "DAY"
        case .week: "WEEK"
        case .month: "MONTH"
        case .quarter: "QUARTER"
        case .year: "YEAR"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.VendorInventory.ReportSpecification.ReportOptions.SellingProgram {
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

extension Amazon.`Selling Partner`.ReportContents.VendorInventory.ReportSpecification.ReportOptions {
    public enum DistributorView: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case manufacturing
        case sourcing
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.VendorInventory.ReportSpecification.ReportOptions {
    public enum ReportPeriod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case week
        case month
        case quarter
        case year
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.VendorInventory.ReportSpecification.ReportOptions {
    public enum SellingProgram: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case retail
        case fresh
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.VendorInventory.ReportSpecification {
    public enum ReportType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case getVendorInventoryReport = "GET_VENDOR_INVENTORY_REPORT"
    }
}

extension Amazon.`Selling Partner`.ReportContents.VendorInventory.ReportSpecification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportOptions: Hashable, Sendable, JSON.Coded {
        @Named("distributorView")
        public var distributorView: Amazon.`Selling Partner`.ReportContents.VendorInventory.ReportSpecification.ReportOptions.DistributorView
        @Named("reportPeriod")
        public var reportPeriod: Amazon.`Selling Partner`.ReportContents.VendorInventory.ReportSpecification.ReportOptions.ReportPeriod
        @Named("sellingProgram")
        public var sellingProgram: Amazon.`Selling Partner`.ReportContents.VendorInventory.ReportSpecification.ReportOptions.SellingProgram

        public init(
            distributorView: Amazon.`Selling Partner`.ReportContents.VendorInventory.ReportSpecification.ReportOptions.DistributorView,
            reportPeriod: Amazon.`Selling Partner`.ReportContents.VendorInventory.ReportSpecification.ReportOptions.ReportPeriod,
            sellingProgram: Amazon.`Selling Partner`.ReportContents.VendorInventory.ReportSpecification.ReportOptions.SellingProgram
        ) {
            self.distributorView = distributorView
            self.reportPeriod = reportPeriod
            self.sellingProgram = sellingProgram
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.VendorInventory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportSpecification: Hashable, Sendable, JSON.Coded {
        @Named("reportType")
        public let reportType: Amazon.`Selling Partner`.ReportContents.VendorInventory.ReportSpecification.ReportType
        @Named("reportOptions")
        public var reportOptions: Amazon.`Selling Partner`.ReportContents.VendorInventory.ReportSpecification.ReportOptions
        @Named("lastUpdatedDate")
        public var lastUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("dataStartTime")
        public var dataStartTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("dataEndTime")
        public var dataEndTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("marketplaceIds")
        public var marketplaceIds: [String]

        public init(
            reportOptions: Amazon.`Selling Partner`.ReportContents.VendorInventory.ReportSpecification.ReportOptions,
            lastUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            dataStartTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            dataEndTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            marketplaceIds: [String]
        ) {
            self.reportOptions = reportOptions
            self.lastUpdatedDate = lastUpdatedDate
            self.dataStartTime = dataStartTime
            self.dataEndTime = dataEndTime
            self.marketplaceIds = marketplaceIds
            self.reportType = .getVendorInventoryReport
        }

        private init(
            reportType: Amazon.`Selling Partner`.ReportContents.VendorInventory.ReportSpecification.ReportType,
            reportOptions: Amazon.`Selling Partner`.ReportContents.VendorInventory.ReportSpecification.ReportOptions,
            lastUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            dataStartTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            dataEndTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            marketplaceIds: [String]
        ) {
            self.reportType = reportType
            self.reportOptions = reportOptions
            self.lastUpdatedDate = lastUpdatedDate
            self.dataStartTime = dataStartTime
            self.dataEndTime = dataEndTime
            self.marketplaceIds = marketplaceIds
        }
    }
}
