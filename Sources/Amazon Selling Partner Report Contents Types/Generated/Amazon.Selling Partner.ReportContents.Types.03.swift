import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct B2bProductOpportunitiesRecommendedForYou: Hashable, Sendable, JSON.Coded {
        public var recommendations: [Amazon.`Selling Partner`.ReportContents.B2bProductOpportunitiesRecommendedForYou.Recommendations]

        public init(recommendations: [Amazon.`Selling Partner`.ReportContents.B2bProductOpportunitiesRecommendedForYou.Recommendations]) {
            self.recommendations = recommendations
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.B2bProductOpportunitiesRecommendedForYou.Recommendations.B2bSalesRankGrowth {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HIGH": .high
            case "MEDIUM": .medium
            case "LOW": .low
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .high: "HIGH"
        case .medium: "MEDIUM"
        case .low: "LOW"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.B2bProductOpportunitiesRecommendedForYou.Recommendations.PageViews {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HIGH": .high
            case "MEDIUM": .medium
            case "LOW": .low
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .high: "HIGH"
        case .medium: "MEDIUM"
        case .low: "LOW"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.B2bProductOpportunitiesRecommendedForYou.Recommendations.ProductPerformance {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TIER_1": .tier1
            case "TIER_2": .tier2
            case "TIER_3": .tier3
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tier1: "TIER_1"
        case .tier2: "TIER_2"
        case .tier3: "TIER_3"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.B2bProductOpportunitiesRecommendedForYou.Recommendations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LowestPriceInTheLastWeek: Hashable, Sendable, JSON.Coded {
        public var amount: JSON.Decimal
        @Named("currencyCode")
        public var currencyCode: String

        public init(amount: JSON.Decimal, currencyCode: String) {
            self.amount = amount
            self.currencyCode = currencyCode
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.B2bProductOpportunitiesRecommendedForYou.Recommendations {
    public enum B2bSalesRankGrowth: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case high
        case medium
        case low
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.B2bProductOpportunitiesRecommendedForYou.Recommendations {
    public enum PageViews: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case high
        case medium
        case low
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.B2bProductOpportunitiesRecommendedForYou.Recommendations {
    public enum ProductPerformance: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tier1
        case tier2
        case tier3
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.B2bProductOpportunitiesRecommendedForYou {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recommendations: Hashable, Sendable, JSON.Coded {
        public var asin: String
        @Named("itemName")
        public var itemName: String?
        public var link: String?
        public var brand: String?
        public var category: String?
        @Named("subCategory")
        public var subCategory: String?
        @Named("lowestPriceInTheLastWeek")
        public var lowestPriceInTheLastWeek: Amazon.`Selling Partner`.ReportContents.B2bProductOpportunitiesRecommendedForYou.Recommendations.LowestPriceInTheLastWeek?
        @Named("hasFBAOffer")
        public var hasFbaOffer: Bool?
        @Named("offerCount")
        public var offerCount: Int64?
        @Named("hasAmazonOffer")
        public var hasAmazonOffer: Bool?
        @Named("hasOfferWithVatInvoiceGeneration")
        public var hasOfferWithVatInvoiceGeneration: Bool?
        @Named("reviewCount")
        public var reviewCount: Int64?
        @Named("b2bSalesRank")
        public var b2bSalesRank: Int64?
        @Named("b2bSalesRankGrowth")
        public var b2bSalesRankGrowth: Amazon.`Selling Partner`.ReportContents.B2bProductOpportunitiesRecommendedForYou.Recommendations.B2bSalesRankGrowth?
        @Named("pageViews")
        public var pageViews: Amazon.`Selling Partner`.ReportContents.B2bProductOpportunitiesRecommendedForYou.Recommendations.PageViews?
        @Named("partNumber")
        public var partNumber: String?
        public var ean: String?
        public var upc: String?
        @Named("modelNumber")
        public var modelNumber: String?
        public var isbn: String?
        @Named("isBrandYouOffer")
        public var isBrandYouOffer: Bool?
        @Named("isCategoryYouOffer")
        public var isCategoryYouOffer: Bool?
        @Named("productPerformance")
        public var productPerformance: Amazon.`Selling Partner`.ReportContents.B2bProductOpportunitiesRecommendedForYou.Recommendations.ProductPerformance?
        @Named("isProductOnAmazon")
        public var isProductOnAmazon: Bool?

        public init(
            asin: String,
            itemName: String? = nil,
            link: String? = nil,
            brand: String? = nil,
            category: String? = nil,
            subCategory: String? = nil,
            lowestPriceInTheLastWeek: Amazon.`Selling Partner`.ReportContents.B2bProductOpportunitiesRecommendedForYou.Recommendations.LowestPriceInTheLastWeek? = nil,
            hasFbaOffer: Bool? = nil,
            offerCount: Int64? = nil,
            hasAmazonOffer: Bool? = nil,
            hasOfferWithVatInvoiceGeneration: Bool? = nil,
            reviewCount: Int64? = nil,
            b2bSalesRank: Int64? = nil,
            b2bSalesRankGrowth: Amazon.`Selling Partner`.ReportContents.B2bProductOpportunitiesRecommendedForYou.Recommendations.B2bSalesRankGrowth? = nil,
            pageViews: Amazon.`Selling Partner`.ReportContents.B2bProductOpportunitiesRecommendedForYou.Recommendations.PageViews? = nil,
            partNumber: String? = nil,
            ean: String? = nil,
            upc: String? = nil,
            modelNumber: String? = nil,
            isbn: String? = nil,
            isBrandYouOffer: Bool? = nil,
            isCategoryYouOffer: Bool? = nil,
            productPerformance: Amazon.`Selling Partner`.ReportContents.B2bProductOpportunitiesRecommendedForYou.Recommendations.ProductPerformance? = nil,
            isProductOnAmazon: Bool? = nil
        ) {
            self.asin = asin
            self.itemName = itemName
            self.link = link
            self.brand = brand
            self.category = category
            self.subCategory = subCategory
            self.lowestPriceInTheLastWeek = lowestPriceInTheLastWeek
            self.hasFbaOffer = hasFbaOffer
            self.offerCount = offerCount
            self.hasAmazonOffer = hasAmazonOffer
            self.hasOfferWithVatInvoiceGeneration = hasOfferWithVatInvoiceGeneration
            self.reviewCount = reviewCount
            self.b2bSalesRank = b2bSalesRank
            self.b2bSalesRankGrowth = b2bSalesRankGrowth
            self.pageViews = pageViews
            self.partNumber = partNumber
            self.ean = ean
            self.upc = upc
            self.modelNumber = modelNumber
            self.isbn = isbn
            self.isBrandYouOffer = isBrandYouOffer
            self.isCategoryYouOffer = isCategoryYouOffer
            self.productPerformance = productPerformance
            self.isProductOnAmazon = isProductOnAmazon
        }
    }
}
