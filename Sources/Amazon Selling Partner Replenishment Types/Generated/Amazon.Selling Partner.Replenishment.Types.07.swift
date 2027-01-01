public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Replenishment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOfferMetricsResponse: Hashable, Sendable, JSON.Coded {
        public var offers: [Amazon.`Selling Partner`.Replenishment.ListOfferMetricsResponseOffer]?
        public var pagination: Amazon.`Selling Partner`.Replenishment.PaginationResponse?

        public init(offers: [Amazon.`Selling Partner`.Replenishment.ListOfferMetricsResponseOffer]? = nil, pagination: Amazon.`Selling Partner`.Replenishment.PaginationResponse? = nil) {
            self.offers = offers
            self.pagination = pagination
        }
    }
}
