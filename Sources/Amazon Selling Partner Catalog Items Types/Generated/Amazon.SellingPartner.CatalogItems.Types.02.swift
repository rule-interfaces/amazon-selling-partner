import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.CatalogItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Item: Hashable, Sendable, JSON.Coded {
        public var asin: String
        public var attributes: JSON?
        public var classifications: [Amazon.SellingPartner.CatalogItems.ItemBrowseClassificationsByMarketplace]?
        public var dimensions: [Amazon.SellingPartner.CatalogItems.ItemDimensionsByMarketplace]?
        public var identifiers: [Amazon.SellingPartner.CatalogItems.ItemIdentifiersByMarketplace]?
        public var images: [Amazon.SellingPartner.CatalogItems.ItemImagesByMarketplace]?
        @Named("productTypes")
        public var productTypes: [Amazon.SellingPartner.CatalogItems.ItemProductTypeByMarketplace]?
        public var relationships: [Amazon.SellingPartner.CatalogItems.ItemRelationshipsByMarketplace]?
        @Named("salesRanks")
        public var salesRanks: [Amazon.SellingPartner.CatalogItems.ItemSalesRanksByMarketplace]?
        public var summaries: [Amazon.SellingPartner.CatalogItems.ItemSummaryByMarketplace]?
        @Named("vendorDetails")
        public var vendorDetails: [Amazon.SellingPartner.CatalogItems.ItemVendorDetailsByMarketplace]?

        public init(
            asin: String,
            attributes: JSON? = nil,
            classifications: [Amazon.SellingPartner.CatalogItems.ItemBrowseClassificationsByMarketplace]? = nil,
            dimensions: [Amazon.SellingPartner.CatalogItems.ItemDimensionsByMarketplace]? = nil,
            identifiers: [Amazon.SellingPartner.CatalogItems.ItemIdentifiersByMarketplace]? = nil,
            images: [Amazon.SellingPartner.CatalogItems.ItemImagesByMarketplace]? = nil,
            productTypes: [Amazon.SellingPartner.CatalogItems.ItemProductTypeByMarketplace]? = nil,
            relationships: [Amazon.SellingPartner.CatalogItems.ItemRelationshipsByMarketplace]? = nil,
            salesRanks: [Amazon.SellingPartner.CatalogItems.ItemSalesRanksByMarketplace]? = nil,
            summaries: [Amazon.SellingPartner.CatalogItems.ItemSummaryByMarketplace]? = nil,
            vendorDetails: [Amazon.SellingPartner.CatalogItems.ItemVendorDetailsByMarketplace]? = nil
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
