import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ListingsItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Item: Hashable, Sendable, JSON.Coded {
        public var sku: String
        public var summaries: [Amazon.`Selling Partner`.ListingsItems.ItemSummaryByMarketplace]?
        public var attributes: JSON?
        public var issues: [Amazon.`Selling Partner`.ListingsItems.Issue]?
        public var offers: [Amazon.`Selling Partner`.ListingsItems.ItemOfferByMarketplace]?
        @Named("fulfillmentAvailability")
        public var fulfillmentAvailability: [Amazon.`Selling Partner`.ListingsItems.FulfillmentAvailability]?
        public var procurement: [Amazon.`Selling Partner`.ListingsItems.ItemProcurement]?
        public var relationships: [Amazon.`Selling Partner`.ListingsItems.ItemRelationshipsByMarketplace]?
        @Named("productTypes")
        public var productTypes: [Amazon.`Selling Partner`.ListingsItems.ItemProductTypeByMarketplace]?

        public init(
            sku: String,
            summaries: [Amazon.`Selling Partner`.ListingsItems.ItemSummaryByMarketplace]? = nil,
            attributes: JSON? = nil,
            issues: [Amazon.`Selling Partner`.ListingsItems.Issue]? = nil,
            offers: [Amazon.`Selling Partner`.ListingsItems.ItemOfferByMarketplace]? = nil,
            fulfillmentAvailability: [Amazon.`Selling Partner`.ListingsItems.FulfillmentAvailability]? = nil,
            procurement: [Amazon.`Selling Partner`.ListingsItems.ItemProcurement]? = nil,
            relationships: [Amazon.`Selling Partner`.ListingsItems.ItemRelationshipsByMarketplace]? = nil,
            productTypes: [Amazon.`Selling Partner`.ListingsItems.ItemProductTypeByMarketplace]? = nil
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
