import Amazon_Selling_Partner_Replenishment
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.Replenishment Tests` {}

extension `Amazon.Selling Partner.Replenishment Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("replenishment-api-model/replenishment-2022-11-07")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/replenishment/2022-11-07/sellingPartners/metrics/search"]["post"]["responses"]["200"],
                at: "POST /replenishment/2022-11-07/sellingPartners/metrics/search 200"
            ),
            as: Amazon.`Selling Partner`.Replenishment.GetSellingPartnerMetricsResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/replenishment/2022-11-07/sellingPartners/metrics/search"]["post"]["responses"]["200"],
                at: "POST /replenishment/2022-11-07/sellingPartners/metrics/search 200"
            ),
            as: AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics.Search.RequestValues.CallAsFunction.self
        )
        count += Example.holds(
            Example.replies(
                paths["/replenishment/2022-11-07/offers/metrics/search"]["post"]["responses"]["200"],
                at: "POST /replenishment/2022-11-07/offers/metrics/search 200"
            ),
            as: Amazon.`Selling Partner`.Replenishment.ListOfferMetricsResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/replenishment/2022-11-07/offers/metrics/search"]["post"]["responses"]["200"],
                at: "POST /replenishment/2022-11-07/offers/metrics/search 200"
            ),
            as: AmazonSellingPartnerReplenishmentContracts.API.Offers.Metrics.Search.RequestValues.CallAsFunction.self
        )
        count += Example.holds(
            Example.replies(
                paths["/replenishment/2022-11-07/offers/search"]["post"]["responses"]["200"],
                at: "POST /replenishment/2022-11-07/offers/search 200"
            ),
            as: Amazon.`Selling Partner`.Replenishment.ListOffersResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/replenishment/2022-11-07/offers/search"]["post"]["responses"]["200"],
                at: "POST /replenishment/2022-11-07/offers/search 200"
            ),
            as: AmazonSellingPartnerReplenishmentContracts.API.Offers.Search.RequestValues.CallAsFunction.self
        )
        #expect(count == 9)
    }
}
