import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CatalogItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Item: Hashable, Sendable, JSON.Coded {
        public var asin: String
        public var attributes: JSON?
        public var classifications: [Amazon.`Selling Partner`.CatalogItems.ItemBrowseClassificationsByMarketplace]?
        public var dimensions: [Amazon.`Selling Partner`.CatalogItems.ItemDimensionsByMarketplace]?
        public var identifiers: [Amazon.`Selling Partner`.CatalogItems.ItemIdentifiersByMarketplace]?
        public var images: [Amazon.`Selling Partner`.CatalogItems.ItemImagesByMarketplace]?
        @Named("productTypes")
        public var productTypes: [Amazon.`Selling Partner`.CatalogItems.ItemProductTypeByMarketplace]?
        public var relationships: [Amazon.`Selling Partner`.CatalogItems.ItemRelationshipsByMarketplace]?
        @Named("salesRanks")
        public var salesRanks: [Amazon.`Selling Partner`.CatalogItems.ItemSalesRanksByMarketplace]?
        public var summaries: [Amazon.`Selling Partner`.CatalogItems.ItemSummaryByMarketplace]?
        @Named("vendorDetails")
        public var vendorDetails: [Amazon.`Selling Partner`.CatalogItems.ItemVendorDetailsByMarketplace]?

        public init(
            asin: String,
            attributes: JSON? = nil,
            classifications: [Amazon.`Selling Partner`.CatalogItems.ItemBrowseClassificationsByMarketplace]? = nil,
            dimensions: [Amazon.`Selling Partner`.CatalogItems.ItemDimensionsByMarketplace]? = nil,
            identifiers: [Amazon.`Selling Partner`.CatalogItems.ItemIdentifiersByMarketplace]? = nil,
            images: [Amazon.`Selling Partner`.CatalogItems.ItemImagesByMarketplace]? = nil,
            productTypes: [Amazon.`Selling Partner`.CatalogItems.ItemProductTypeByMarketplace]? = nil,
            relationships: [Amazon.`Selling Partner`.CatalogItems.ItemRelationshipsByMarketplace]? = nil,
            salesRanks: [Amazon.`Selling Partner`.CatalogItems.ItemSalesRanksByMarketplace]? = nil,
            summaries: [Amazon.`Selling Partner`.CatalogItems.ItemSummaryByMarketplace]? = nil,
            vendorDetails: [Amazon.`Selling Partner`.CatalogItems.ItemVendorDetailsByMarketplace]? = nil
        ) {
            self.asin = asin
            self.attributes = attributes
            self.classifications = classifications
            self.dimensions = dimensions
            self.identifiers = identifiers
            self.images = images
            self.productTypes = productTypes
            self.relationships = relationships
            self.salesRanks = salesRanks
            self.summaries = summaries
            self.vendorDetails = vendorDetails
        }
    }
}
