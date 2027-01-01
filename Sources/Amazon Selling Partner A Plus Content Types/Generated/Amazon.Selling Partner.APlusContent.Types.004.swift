import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentDocument: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("contentType")
        public var contentType: Amazon.`Selling Partner`.APlusContent.ContentDocument.ContentType
        public var locale: String
        @Named("contentModuleList")
        public var contentModuleList: [Amazon.`Selling Partner`.APlusContent.ContentModule]
        @Named("contentSubType")
        public var contentSubType: String?

        public init(
            name: String,
            contentType: Amazon.`Selling Partner`.APlusContent.ContentDocument.ContentType,
            locale: String,
            contentModuleList: [Amazon.`Selling Partner`.APlusContent.ContentModule],
            contentSubType: String? = nil
        ) {
            self.name = name
            self.contentType = contentType
            self.locale = locale
            self.contentModuleList = contentModuleList
            self.contentSubType = contentSubType
        }
    }
}

extension Amazon.`Selling Partner`.APlusContent.ContentDocument.ContentType {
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

extension Amazon.`Selling Partner`.APlusContent.ContentDocument {
    public enum ContentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ebc
        case emc
        case brandStory
        case other(String)
    }
}
