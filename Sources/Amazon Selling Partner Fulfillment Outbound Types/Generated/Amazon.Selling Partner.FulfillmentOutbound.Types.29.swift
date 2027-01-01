public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfferResult: Hashable, Sendable, JSON.Coded {
        public var item: Amazon.`Selling Partner`.FulfillmentOutbound.OfferItem?
        public var offers: [Amazon.`Selling Partner`.FulfillmentOutbound.OfferOption]?
        public var constraints: [Amazon.`Selling Partner`.FulfillmentOutbound.Constraint]?

        public init(
            item: Amazon.`Selling Partner`.FulfillmentOutbound.OfferItem? = nil,
            offers: [Amazon.`Selling Partner`.FulfillmentOutbound.OfferOption]? = nil,
            constraints: [Amazon.`Selling Partner`.FulfillmentOutbound.Constraint]? = nil
        ) {
            self.item = item
            self.offers = offers
            self.constraints = constraints
        }
    }
}
