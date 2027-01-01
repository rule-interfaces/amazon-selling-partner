import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AsinMetadata: Hashable, Sendable, JSON.Coded {
        public var asin: String
        @Named("badgeSet")
        public var badgeSet: [Amazon.`Selling Partner`.APlusContent.AsinMetadata.BadgeSet]?
        public var parent: String?
        public var title: String?
        @Named("imageUrl")
        public var imageUrl: String?
        @Named("contentReferenceKeySet")
        public var contentReferenceKeySet: [String]?

        public init(
            asin: String,
            badgeSet: [Amazon.`Selling Partner`.APlusContent.AsinMetadata.BadgeSet]? = nil,
            parent: String? = nil,
            title: String? = nil,
            imageUrl: String? = nil,
            contentReferenceKeySet: [String]? = nil
        ) {
            self.asin = asin
            self.badgeSet = badgeSet
            self.parent = parent
            self.title = title
            self.imageUrl = imageUrl
            self.contentReferenceKeySet = contentReferenceKeySet
        }
    }
}

extension Amazon.`Selling Partner`.APlusContent.AsinMetadata.BadgeSet {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BRAND_NOT_ELIGIBLE": .brandNotEligible
            case "CATALOG_NOT_FOUND": .catalogNotFound
            case "CONTENT_NOT_PUBLISHED": .contentNotPublished
            case "CONTENT_PUBLISHED": .contentPublished
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .brandNotEligible: "BRAND_NOT_ELIGIBLE"
        case .catalogNotFound: "CATALOG_NOT_FOUND"
        case .contentNotPublished: "CONTENT_NOT_PUBLISHED"
        case .contentPublished: "CONTENT_PUBLISHED"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.APlusContent.AsinMetadata {
    public enum BadgeSet: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case brandNotEligible
        case catalogNotFound
        case contentNotPublished
        case contentPublished
        case other(String)
    }
}
