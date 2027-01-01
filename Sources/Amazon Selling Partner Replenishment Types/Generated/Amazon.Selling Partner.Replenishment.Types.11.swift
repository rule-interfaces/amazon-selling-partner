public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Replenishment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOffersResponse: Hashable, Sendable, JSON.Coded {
        public var offers: [Amazon.`Selling Partner`.Replenishment.ListOffersResponseOffer]?
        public var pagination: Amazon.`Selling Partner`.Replenishment.PaginationResponse?

        public init(offers: [Amazon.`Selling Partner`.Replenishment.ListOffersResponseOffer]? = nil, pagination: Amazon.`Selling Partner`.Replenishment.PaginationResponse? = nil) {
            self.offers = offers
            self.pagination = pagination
        }
    }
}
