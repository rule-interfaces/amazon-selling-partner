public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Replenishment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOfferMetricsResponse: Hashable, Sendable, JSON.Coded {
        public var offers: [Amazon.SellingPartner.Replenishment.ListOfferMetricsResponseOffer]?
        public var pagination: Amazon.SellingPartner.Replenishment.PaginationResponse?

        public init(offers: [Amazon.SellingPartner.Replenishment.ListOfferMetricsResponseOffer]? = nil, pagination: Amazon.SellingPartner.Replenishment.PaginationResponse? = nil) {
            self.offers = offers
            self.pagination = pagination
        }
    }
}
