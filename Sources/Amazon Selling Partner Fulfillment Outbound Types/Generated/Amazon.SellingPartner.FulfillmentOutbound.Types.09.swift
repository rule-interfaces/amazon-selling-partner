import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOffersResponse: Hashable, Sendable, JSON.Coded {
        @Named("offerResults")
        public var offerResults: [Amazon.SellingPartner.FulfillmentOutbound.OfferResult]?

        public init(offerResults: [Amazon.SellingPartner.FulfillmentOutbound.OfferResult]? = nil) {
            self.offerResults = offerResults
        }
    }
}
