public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfferResult: Hashable, Sendable, JSON.Coded {
        public var item: Amazon.SellingPartner.FulfillmentOutbound.OfferItem?
        public var offers: [Amazon.SellingPartner.FulfillmentOutbound.OfferOption]?
        public var constraints: [Amazon.SellingPartner.FulfillmentOutbound.Constraint]?

        public init(
            item: Amazon.SellingPartner.FulfillmentOutbound.OfferItem? = nil,
            offers: [Amazon.SellingPartner.FulfillmentOutbound.OfferOption]? = nil,
            constraints: [Amazon.SellingPartner.FulfillmentOutbound.Constraint]? = nil
        ) {
            self.item = item
            self.offers = offers
            self.constraints = constraints
        }
    }
}
