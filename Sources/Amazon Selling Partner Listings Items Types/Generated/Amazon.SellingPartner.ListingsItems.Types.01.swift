import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ListingsItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Item: Hashable, Sendable, JSON.Coded {
        public var sku: String
        public var summaries: [Amazon.SellingPartner.ListingsItems.ItemSummaryByMarketplace]?
        public var attributes: JSON?
        public var issues: [Amazon.SellingPartner.ListingsItems.Issue]?
        public var offers: [Amazon.SellingPartner.ListingsItems.ItemOfferByMarketplace]?
        @Named("fulfillmentAvailability")
        public var fulfillmentAvailability: [Amazon.SellingPartner.ListingsItems.FulfillmentAvailability]?
        public var procurement: [Amazon.SellingPartner.ListingsItems.ItemProcurement]?
        public var relationships: [Amazon.SellingPartner.ListingsItems.ItemRelationshipsByMarketplace]?
        @Named("productTypes")
        public var productTypes: [Amazon.SellingPartner.ListingsItems.ItemProductTypeByMarketplace]?

        public init(
            sku: String,
            summaries: [Amazon.SellingPartner.ListingsItems.ItemSummaryByMarketplace]? = nil,
            attributes: JSON? = nil,
            issues: [Amazon.SellingPartner.ListingsItems.Issue]? = nil,
            offers: [Amazon.SellingPartner.ListingsItems.ItemOfferByMarketplace]? = nil,
            fulfillmentAvailability: [Amazon.SellingPartner.ListingsItems.FulfillmentAvailability]? = nil,
            procurement: [Amazon.SellingPartner.ListingsItems.ItemProcurement]? = nil,
            relationships: [Amazon.SellingPartner.ListingsItems.ItemRelationshipsByMarketplace]? = nil,
            productTypes: [Amazon.SellingPartner.ListingsItems.ItemProductTypeByMarketplace]? = nil
        ) {
            self.sku = sku
            self.summaries = summaries
            self.attributes = attributes
            self.issues = issues
            self.offers = offers
            self.fulfillmentAvailability = fulfillmentAvailability
            self.procurement = procurement
            self.relationships = relationships
            self.productTypes = productTypes
        }
    }
}
