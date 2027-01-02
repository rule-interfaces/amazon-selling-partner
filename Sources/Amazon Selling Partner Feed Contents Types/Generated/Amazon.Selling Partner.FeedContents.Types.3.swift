import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FeedContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListingsFeed: Hashable, Sendable, JSON.Coded {
        public var header: Amazon.`Selling Partner`.FeedContents.ListingsFeed.Header
        public var messages: [Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages]

        public init(header: Amazon.`Selling Partner`.FeedContents.ListingsFeed.Header, messages: [Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages]) {
            self.header = header
            self.messages = messages
        }
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeed.Header.Version {
    public var description: String { rawValue }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeed.Header.Report.IncludedData {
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

extension Amazon.`Selling Partner`.FeedContents.ListingsFeed.Header.Report.ApiVersion {
    public var description: String { rawValue }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeed.Header.Report {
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

extension Amazon.`Selling Partner`.FeedContents.ListingsFeed.Header.Report {
    public enum ApiVersion: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case _20210801 = "2021-08-01"
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeed.Header {
    public enum Version: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case _20 = "2.0"
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeed.Header {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Report: Hashable, Sendable, JSON.Coded {
        @Named("includedData")
        public var includedData: [Amazon.`Selling Partner`.FeedContents.ListingsFeed.Header.Report.IncludedData]
        @Named("apiVersion")
        public let apiVersion: Amazon.`Selling Partner`.FeedContents.ListingsFeed.Header.Report.ApiVersion

        public init(includedData: [Amazon.`Selling Partner`.FeedContents.ListingsFeed.Header.Report.IncludedData]) {
            self.includedData = includedData
            self.apiVersion = ._20210801
        }

        private init(
            includedData: [Amazon.`Selling Partner`.FeedContents.ListingsFeed.Header.Report.IncludedData],
            apiVersion: Amazon.`Selling Partner`.FeedContents.ListingsFeed.Header.Report.ApiVersion
        ) {
            self.includedData = includedData
            self.apiVersion = apiVersion
        }
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.Update.OperationType {
    public var description: String { rawValue }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.Update.Requirements {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LISTING": .listing
            case "LISTING_PRODUCT_ONLY": .listingProductOnly
            case "LISTING_OFFER_ONLY": .listingOfferOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .listing: "LISTING"
        case .listingProductOnly: "LISTING_PRODUCT_ONLY"
        case .listingOfferOnly: "LISTING_OFFER_ONLY"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.Update {
    public enum OperationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case update = "UPDATE"
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.Update {
    public enum Requirements: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case listing
        case listingProductOnly
        case listingOfferOnly
        case other(String)
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.Delete.OperationType {
    public var description: String { rawValue }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.Delete {
    public enum OperationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case delete = "DELETE"
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.PartialUpdate.OperationType {
    public var description: String { rawValue }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.PartialUpdate {
    public enum OperationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case partialUpdate = "PARTIAL_UPDATE"
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.Patch.OperationType {
    public var description: String { rawValue }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.Patch.Patches.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add": .add
            case "replace": .replace
            case "merge": .merge
            case "delete": .delete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "add"
        case .replace: "replace"
        case .merge: "merge"
        case .delete: "delete"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.Patch.Patches {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case replace
        case merge
        case delete
        case other(String)
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.Patch {
    public enum OperationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case patch = "PATCH"
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.Patch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Patches: Hashable, Sendable, JSON.Coded {
        public var op: Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.Patch.Patches.Op
        public var path: String
        public var value: [JSON]?

        public init(op: Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.Patch.Patches.Op, path: String, value: [JSON]? = nil) {
            self.op = op
            self.path = path
            self.value = value
        }
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages {
    public static var coder: Amazon.`Selling Partner`.FeedContents.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["operationType"] == .string("UPDATE") { return .update(try Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.Update.coder.parse(json: json)) }
                if json.isObject && json["operationType"] == .string("PARTIAL_UPDATE") {
                    return .partialUpdate(try Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.PartialUpdate.coder.parse(json: json))
                }
                if json.isObject && json["operationType"] == .string("PATCH") { return .patch(try Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.Patch.coder.parse(json: json)) }
                if json.isObject && json["operationType"] == .string("DELETE") { return .delete(try Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.Delete.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .update(let value): try Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.Update.coder.json(value)
                case .delete(let value): try Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.Delete.coder.json(value)
                case .partialUpdate(let value): try Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.PartialUpdate.coder.json(value)
                case .patch(let value): try Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.Patch.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("messageId")
        public var messageId: Int64
        public var sku: String
        @Named("operationType")
        public let operationType: Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.Update.OperationType
        @Named("productType")
        public var productType: String
        public var attributes: JSON
        public var requirements: Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.Update.Requirements?
        public var patches: JSON?

        public init(
            messageId: Int64,
            sku: String,
            productType: String,
            attributes: JSON,
            requirements: Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.Update.Requirements? = nil,
            patches: JSON? = nil
        ) {
            self.messageId = messageId
            self.sku = sku
            self.productType = productType
            self.attributes = attributes
            self.requirements = requirements
            self.patches = patches
            self.operationType = .update
        }

        private init(
            messageId: Int64,
            sku: String,
            operationType: Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.Update.OperationType,
            productType: String,
            attributes: JSON,
            requirements: Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.Update.Requirements?,
            patches: JSON?
        ) {
            self.messageId = messageId
            self.sku = sku
            self.operationType = operationType
            self.productType = productType
            self.attributes = attributes
            self.requirements = requirements
            self.patches = patches
        }
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("messageId")
        public var messageId: Int64
        public var sku: String
        @Named("operationType")
        public let operationType: Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.Delete.OperationType
        @Named("productType")
        public var productType: JSON?
        public var requirements: JSON?
        public var attributes: JSON?
        public var patches: JSON?

        public init(messageId: Int64, sku: String, productType: JSON? = nil, requirements: JSON? = nil, attributes: JSON? = nil, patches: JSON? = nil) {
            self.messageId = messageId
            self.sku = sku
            self.productType = productType
            self.requirements = requirements
            self.attributes = attributes
            self.patches = patches
            self.operationType = .delete
        }

        private init(
            messageId: Int64,
            sku: String,
            operationType: Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.Delete.OperationType,
            productType: JSON?,
            requirements: JSON?,
            attributes: JSON?,
            patches: JSON?
        ) {
            self.messageId = messageId
            self.sku = sku
            self.operationType = operationType
            self.productType = productType
            self.requirements = requirements
            self.attributes = attributes
            self.patches = patches
        }
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PartialUpdate: Hashable, Sendable, JSON.Coded {
        @Named("messageId")
        public var messageId: Int64
        public var sku: String
        @Named("operationType")
        public let operationType: Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.PartialUpdate.OperationType
        @Named("productType")
        public var productType: String
        public var attributes: JSON
        public var requirements: JSON?
        public var patches: JSON?

        public init(messageId: Int64, sku: String, productType: String, attributes: JSON, requirements: JSON? = nil, patches: JSON? = nil) {
            self.messageId = messageId
            self.sku = sku
            self.productType = productType
            self.attributes = attributes
            self.requirements = requirements
            self.patches = patches
            self.operationType = .partialUpdate
        }

        private init(
            messageId: Int64,
            sku: String,
            operationType: Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.PartialUpdate.OperationType,
            productType: String,
            attributes: JSON,
            requirements: JSON?,
            patches: JSON?
        ) {
            self.messageId = messageId
            self.sku = sku
            self.operationType = operationType
            self.productType = productType
            self.attributes = attributes
            self.requirements = requirements
            self.patches = patches
        }
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Patch: Hashable, Sendable, JSON.Coded {
        @Named("messageId")
        public var messageId: Int64
        public var sku: String
        @Named("operationType")
        public let operationType: Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.Patch.OperationType
        @Named("productType")
        public var productType: String
        public var patches: [Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.Patch.Patches]
        public var requirements: JSON?
        public var attributes: JSON?

        public init(
            messageId: Int64,
            sku: String,
            productType: String,
            patches: [Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.Patch.Patches],
            requirements: JSON? = nil,
            attributes: JSON? = nil
        ) {
            self.messageId = messageId
            self.sku = sku
            self.productType = productType
            self.patches = patches
            self.requirements = requirements
            self.attributes = attributes
            self.operationType = .patch
        }

        private init(
            messageId: Int64,
            sku: String,
            operationType: Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.Patch.OperationType,
            productType: String,
            patches: [Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.Patch.Patches],
            requirements: JSON?,
            attributes: JSON?
        ) {
            self.messageId = messageId
            self.sku = sku
            self.operationType = operationType
            self.productType = productType
            self.patches = patches
            self.requirements = requirements
            self.attributes = attributes
        }
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Header: Hashable, Sendable, JSON.Coded {
        @Named("sellerId")
        public var sellerId: String
        public let version: Amazon.`Selling Partner`.FeedContents.ListingsFeed.Header.Version
        @Named("issueLocale")
        public var issueLocale: String?
        public var report: Amazon.`Selling Partner`.FeedContents.ListingsFeed.Header.Report?

        public init(sellerId: String, issueLocale: String? = nil, report: Amazon.`Selling Partner`.FeedContents.ListingsFeed.Header.Report? = nil) {
            self.sellerId = sellerId
            self.issueLocale = issueLocale
            self.report = report
            self.version = ._20
        }

        private init(
            sellerId: String,
            version: Amazon.`Selling Partner`.FeedContents.ListingsFeed.Header.Version,
            issueLocale: String?,
            report: Amazon.`Selling Partner`.FeedContents.ListingsFeed.Header.Report?
        ) {
            self.sellerId = sellerId
            self.version = version
            self.issueLocale = issueLocale
            self.report = report
        }
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeed {
    public enum Messages: Hashable, Sendable, JSON.Coded {
        indirect case update(Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.Update)
        indirect case delete(Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.Delete)
        indirect case partialUpdate(Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.PartialUpdate)
        indirect case patch(Amazon.`Selling Partner`.FeedContents.ListingsFeed.Messages.Patch)
        case other(JSON)
    }
}
