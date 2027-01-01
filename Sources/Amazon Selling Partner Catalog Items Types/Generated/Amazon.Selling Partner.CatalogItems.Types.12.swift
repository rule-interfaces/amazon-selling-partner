public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.CatalogItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemSummaryByMarketplace: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("adultProduct")
        public var adultProduct: Bool?
        public var autographed: Bool?
        public var brand: String?
        @Named("browseClassification")
        public var browseClassification: Amazon.`Selling Partner`.CatalogItems.ItemBrowseClassification?
        public var color: String?
        public var contributors: [Amazon.`Selling Partner`.CatalogItems.ItemContributor]?
        @Named("itemClassification")
        public var itemClassification: Amazon.`Selling Partner`.CatalogItems.ItemSummaryByMarketplace.ItemClassification?
        @Named("itemName")
        public var itemName: String?
        public var manufacturer: String?
        public var memorabilia: Bool?
        @Named("modelNumber")
        public var modelNumber: String?
        @Named("packageQuantity")
        public var packageQuantity: Int64?
        @Named("partNumber")
        public var partNumber: String?
        @Named("releaseDate")
        public var releaseDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var size: String?
        public var style: String?
        @Named("tradeInEligible")
        public var tradeInEligible: Bool?
        @Named("websiteDisplayGroup")
        public var websiteDisplayGroup: String?
        @Named("websiteDisplayGroupName")
        public var websiteDisplayGroupName: String?

        public init(
            marketplaceId: String,
            adultProduct: Bool? = nil,
            autographed: Bool? = nil,
            brand: String? = nil,
            browseClassification: Amazon.`Selling Partner`.CatalogItems.ItemBrowseClassification? = nil,
            color: String? = nil,
            contributors: [Amazon.`Selling Partner`.CatalogItems.ItemContributor]? = nil,
            itemClassification: Amazon.`Selling Partner`.CatalogItems.ItemSummaryByMarketplace.ItemClassification? = nil,
            itemName: String? = nil,
            manufacturer: String? = nil,
            memorabilia: Bool? = nil,
            modelNumber: String? = nil,
            packageQuantity: Int64? = nil,
            partNumber: String? = nil,
            releaseDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            size: String? = nil,
            style: String? = nil,
            tradeInEligible: Bool? = nil,
            websiteDisplayGroup: String? = nil,
            websiteDisplayGroupName: String? = nil
        ) {
            self.marketplaceId = marketplaceId
            self.adultProduct = adultProduct
            self.autographed = autographed
            self.brand = brand
            self.browseClassification = browseClassification
            self.color = color
            self.contributors = contributors
            self.itemClassification = itemClassification
            self.itemName = itemName
            self.manufacturer = manufacturer
            self.memorabilia = memorabilia
            self.modelNumber = modelNumber
            self.packageQuantity = packageQuantity
            self.partNumber = partNumber
            self.releaseDate = releaseDate
            self.size = size
            self.style = style
            self.tradeInEligible = tradeInEligible
            self.websiteDisplayGroup = websiteDisplayGroup
            self.websiteDisplayGroupName = websiteDisplayGroupName
        }
    }
}

extension Amazon.`Selling Partner`.CatalogItems.ItemSummaryByMarketplace.ItemClassification {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BASE_PRODUCT": .baseProduct
            case "OTHER": .other
            case "PRODUCT_BUNDLE": .productBundle
            case "VARIATION_PARENT": .variationParent
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .baseProduct: "BASE_PRODUCT"
        case .other: "OTHER"
        case .productBundle: "PRODUCT_BUNDLE"
        case .variationParent: "VARIATION_PARENT"
        case .otherValue(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.CatalogItems.ItemSummaryByMarketplace {
    public enum ItemClassification: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case baseProduct
        case other
        case productBundle
        case variationParent
        case otherValue(String)
    }
}
