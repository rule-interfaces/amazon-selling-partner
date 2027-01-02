import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FeedContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListingsFeedProcessingReport: Hashable, Sendable, JSON.Coded {
        public var header: Amazon.`Selling Partner`.FeedContents.ListingsFeedProcessingReport.Header
        public var issues: [Amazon.`Selling Partner`.FeedContents.ListingsFeedProcessingReport.Issues]
        public var summary: Amazon.`Selling Partner`.FeedContents.ListingsFeedProcessingReport.Summary
        public var items: [JSON]?

        public init(
            header: Amazon.`Selling Partner`.FeedContents.ListingsFeedProcessingReport.Header,
            issues: [Amazon.`Selling Partner`.FeedContents.ListingsFeedProcessingReport.Issues],
            summary: Amazon.`Selling Partner`.FeedContents.ListingsFeedProcessingReport.Summary,
            items: [JSON]? = nil
        ) {
            self.header = header
            self.issues = issues
            self.summary = summary
            self.items = items
        }
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeedProcessingReport.Header.Version {
    public var description: String { rawValue }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeedProcessingReport.Header.Report.IncludedData {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "summaries": .summaries
            case "attributes": .attributes
            case "issues": .issues
            case "offers": .offers
            case "fulfillmentAvailability": .fulfillmentAvailability
            case "procurement": .procurement
            case "relationships": .relationships
            case "productTypes": .productTypes
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .summaries: "summaries"
        case .attributes: "attributes"
        case .issues: "issues"
        case .offers: "offers"
        case .fulfillmentAvailability: "fulfillmentAvailability"
        case .procurement: "procurement"
        case .relationships: "relationships"
        case .productTypes: "productTypes"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeedProcessingReport.Header.Report.ApiVersion {
    public var description: String { rawValue }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeedProcessingReport.Header.Report {
    public enum IncludedData: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case summaries
        case attributes
        case issues
        case offers
        case fulfillmentAvailability
        case procurement
        case relationships
        case productTypes
        case other(String)
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeedProcessingReport.Header.Report {
    public enum ApiVersion: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case _20210801 = "2021-08-01"
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeedProcessingReport.Header {
    public enum Version: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case _20 = "2.0"
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeedProcessingReport.Header {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Report: Hashable, Sendable, JSON.Coded {
        @Named("includedData")
        public var includedData: [Amazon.`Selling Partner`.FeedContents.ListingsFeedProcessingReport.Header.Report.IncludedData]
        @Named("apiVersion")
        public let apiVersion: Amazon.`Selling Partner`.FeedContents.ListingsFeedProcessingReport.Header.Report.ApiVersion

        public init(includedData: [Amazon.`Selling Partner`.FeedContents.ListingsFeedProcessingReport.Header.Report.IncludedData]) {
            self.includedData = includedData
            self.apiVersion = ._20210801
        }

        private init(
            includedData: [Amazon.`Selling Partner`.FeedContents.ListingsFeedProcessingReport.Header.Report.IncludedData],
            apiVersion: Amazon.`Selling Partner`.FeedContents.ListingsFeedProcessingReport.Header.Report.ApiVersion
        ) {
            self.includedData = includedData
            self.apiVersion = apiVersion
        }
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeedProcessingReport.Issues.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ERROR": .error
            case "WARNING": .warning
            case "INFO": .info
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .error: "ERROR"
        case .warning: "WARNING"
        case .info: "INFO"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeedProcessingReport.Issues {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case warning
        case info
        case other(String)
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeedProcessingReport.Summary {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemSummary: Hashable, Sendable, JSON.Coded {
        public var items: Int64
        public var errors: Int64
        public var warnings: Int64

        public init(items: Int64, errors: Int64, warnings: Int64) {
            self.items = items
            self.errors = errors
            self.warnings = warnings
        }
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeedProcessingReport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Header: Hashable, Sendable, JSON.Coded {
        @Named("sellerId")
        public var sellerId: String
        public let version: Amazon.`Selling Partner`.FeedContents.ListingsFeedProcessingReport.Header.Version
        @Named("feedId")
        public var feedId: String
        public var report: Amazon.`Selling Partner`.FeedContents.ListingsFeedProcessingReport.Header.Report?

        public init(sellerId: String, feedId: String, report: Amazon.`Selling Partner`.FeedContents.ListingsFeedProcessingReport.Header.Report? = nil) {
            self.sellerId = sellerId
            self.feedId = feedId
            self.report = report
            self.version = ._20
        }

        private init(
            sellerId: String,
            version: Amazon.`Selling Partner`.FeedContents.ListingsFeedProcessingReport.Header.Version,
            feedId: String,
            report: Amazon.`Selling Partner`.FeedContents.ListingsFeedProcessingReport.Header.Report?
        ) {
            self.sellerId = sellerId
            self.version = version
            self.feedId = feedId
            self.report = report
        }
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeedProcessingReport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Issues: Hashable, Sendable, JSON.Coded {
        public var severity: Amazon.`Selling Partner`.FeedContents.ListingsFeedProcessingReport.Issues.Severity
        public var message: String
        @Named("messageId")
        public var messageId: Int64?
        public var sku: String?
        public var code: String?
        @Named("attributeName")
        public var attributeName: String?

        public init(
            severity: Amazon.`Selling Partner`.FeedContents.ListingsFeedProcessingReport.Issues.Severity,
            message: String,
            messageId: Int64? = nil,
            sku: String? = nil,
            code: String? = nil,
            attributeName: String? = nil
        ) {
            self.severity = severity
            self.message = message
            self.messageId = messageId
            self.sku = sku
            self.code = code
            self.attributeName = attributeName
        }
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeedProcessingReport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summary: Hashable, Sendable, JSON.Coded {
        public var errors: Int64
        public var warnings: Int64
        @Named("messagesProcessed")
        public var messagesProcessed: Int64
        @Named("messagesAccepted")
        public var messagesAccepted: Int64
        @Named("messagesInvalid")
        public var messagesInvalid: Int64
        @Named("itemSummary")
        public var itemSummary: Amazon.`Selling Partner`.FeedContents.ListingsFeedProcessingReport.Summary.ItemSummary?

        public init(
            errors: Int64,
            warnings: Int64,
            messagesProcessed: Int64,
            messagesAccepted: Int64,
            messagesInvalid: Int64,
            itemSummary: Amazon.`Selling Partner`.FeedContents.ListingsFeedProcessingReport.Summary.ItemSummary? = nil
        ) {
            self.errors = errors
            self.warnings = warnings
            self.messagesProcessed = messagesProcessed
            self.messagesAccepted = messagesAccepted
            self.messagesInvalid = messagesInvalid
            self.itemSummary = itemSummary
        }
    }
}
