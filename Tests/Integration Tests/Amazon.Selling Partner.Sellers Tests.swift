import Amazon_Selling_Partner_Sellers
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.Sellers Tests` {}

extension `Amazon.Selling Partner.Sellers Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("sellers-api-model/sellers")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/sellers/v1/marketplaceParticipations"]["get"]["responses"]["200"],
                at: "GET /sellers/v1/marketplaceParticipations 200"
            ),
            as: Amazon.`Selling Partner`.Sellers.GetMarketplaceParticipationsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/sellers/v1/account"]["get"]["responses"]["200"],
                at: "GET /sellers/v1/account 200"
            ),
            as: Amazon.`Selling Partner`.Sellers.GetAccountResponse.self
        )
        #expect(count == 4)
    }
}
