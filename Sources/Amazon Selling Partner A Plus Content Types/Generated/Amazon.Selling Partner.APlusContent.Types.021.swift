import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublishRecord: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        public var locale: String
        public var asin: String
        @Named("contentType")
        public var contentType: Amazon.`Selling Partner`.APlusContent.PublishRecord.ContentType
        @Named("contentReferenceKey")
        public var contentReferenceKey: String
        @Named("contentSubType")
        public var contentSubType: String?

        public init(
            marketplaceId: String,
            locale: String,
            asin: String,
            contentType: Amazon.`Selling Partner`.APlusContent.PublishRecord.ContentType,
            contentReferenceKey: String,
            contentSubType: String? = nil
        ) {
            self.marketplaceId = marketplaceId
            self.locale = locale
            self.asin = asin
            self.contentType = contentType
            self.contentReferenceKey = contentReferenceKey
            self.contentSubType = contentSubType
        }
    }
}

extension Amazon.`Selling Partner`.APlusContent.PublishRecord.ContentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EBC": .ebc
            case "EMC": .emc
            case "BrandStory": .brandStory
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ebc: "EBC"
        case .emc: "EMC"
        case .brandStory: "BrandStory"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.APlusContent.PublishRecord {
    public enum ContentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ebc
        case emc
        case brandStory
        case other(String)
    }
}
