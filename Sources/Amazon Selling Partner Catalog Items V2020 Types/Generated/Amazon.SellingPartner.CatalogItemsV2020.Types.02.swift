import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.CatalogItemsV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Item: Hashable, Sendable, JSON.Coded {
        public var asin: String
        public var attributes: JSON?
        public var identifiers: [Amazon.SellingPartner.CatalogItemsV2020.ItemIdentifiersByMarketplace]?
        public var images: [Amazon.SellingPartner.CatalogItemsV2020.ItemImagesByMarketplace]?
        @Named("productTypes")
        public var productTypes: [Amazon.SellingPartner.CatalogItemsV2020.ItemProductTypeByMarketplace]?
        @Named("salesRanks")
        public var salesRanks: [Amazon.SellingPartner.CatalogItemsV2020.ItemSalesRanksByMarketplace]?
        public var summaries: [Amazon.SellingPartner.CatalogItemsV2020.ItemSummaryByMarketplace]?
        public var variations: [Amazon.SellingPartner.CatalogItemsV2020.ItemVariationsByMarketplace]?
        @Named("vendorDetails")
        public var vendorDetails: [Amazon.SellingPartner.CatalogItemsV2020.ItemVendorDetailsByMarketplace]?

        public init(
            asin: String,
            attributes: JSON? = nil,
            identifiers: [Amazon.SellingPartner.CatalogItemsV2020.ItemIdentifiersByMarketplace]? = nil,
            images: [Amazon.SellingPartner.CatalogItemsV2020.ItemImagesByMarketplace]? = nil,
            productTypes: [Amazon.SellingPartner.CatalogItemsV2020.ItemProductTypeByMarketplace]? = nil,
            salesRanks: [Amazon.SellingPartner.CatalogItemsV2020.ItemSalesRanksByMarketplace]? = nil,
            summaries: [Amazon.SellingPartner.CatalogItemsV2020.ItemSummaryByMarketplace]? = nil,
            variations: [Amazon.SellingPartner.CatalogItemsV2020.ItemVariationsByMarketplace]? = nil,
            vendorDetails: [Amazon.SellingPartner.CatalogItemsV2020.ItemVendorDetailsByMarketplace]? = nil
        ) {
            self.asin = asin
            self.attributes = attributes
            self.identifiers = identifiers
            self.images = images
            self.productTypes = productTypes
            self.salesRanks = salesRanks
            self.summaries = summaries
            self.variations = variations
            self.vendorDetails = vendorDetails
        }
    }
}
