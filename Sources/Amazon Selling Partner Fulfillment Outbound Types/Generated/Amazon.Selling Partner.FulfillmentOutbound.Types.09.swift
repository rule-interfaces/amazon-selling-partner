import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOffersResponse: Hashable, Sendable, JSON.Coded {
        @Named("offerResults")
        public var offerResults: [Amazon.`Selling Partner`.FulfillmentOutbound.OfferResult]?

        public init(offerResults: [Amazon.`Selling Partner`.FulfillmentOutbound.OfferResult]? = nil) {
            self.offerResults = offerResults
        }
    }
}
