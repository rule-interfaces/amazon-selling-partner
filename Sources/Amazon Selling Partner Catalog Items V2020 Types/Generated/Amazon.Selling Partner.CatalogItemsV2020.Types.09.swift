import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CatalogItemsV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemSummaryByMarketplace: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("brandName")
        public var brandName: String?
        @Named("browseNode")
        public var browseNode: String?
        @Named("colorName")
        public var colorName: String?
        @Named("itemName")
        public var itemName: String?
        public var manufacturer: String?
        @Named("modelNumber")
        public var modelNumber: String?
        @Named("sizeName")
        public var sizeName: String?
        @Named("styleName")
        public var styleName: String?

        public init(
            marketplaceId: String,
            brandName: String? = nil,
            browseNode: String? = nil,
            colorName: String? = nil,
            itemName: String? = nil,
            manufacturer: String? = nil,
            modelNumber: String? = nil,
            sizeName: String? = nil,
            styleName: String? = nil
        ) {
            self.marketplaceId = marketplaceId
            self.brandName = brandName
            self.browseNode = browseNode
            self.colorName = colorName
            self.itemName = itemName
            self.manufacturer = manufacturer
            self.modelNumber = modelNumber
            self.sizeName = sizeName
            self.styleName = styleName
        }
    }
}
