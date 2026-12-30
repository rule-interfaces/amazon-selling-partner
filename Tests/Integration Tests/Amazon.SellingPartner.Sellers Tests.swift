import Amazon_Selling_Partner_Sellers
import JSON
import Testing

@Suite struct `Amazon.SellingPartner.Sellers Tests` {}

extension `Amazon.SellingPartner.Sellers Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("sellers-api-model/sellers")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/sellers/v1/marketplaceParticipations"]["get"]["responses"]["200"],
                at: "GET /sellers/v1/marketplaceParticipations 200"
            ),
            as: Amazon.SellingPartner.Sellers.GetMarketplaceParticipationsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/sellers/v1/account"]["get"]["responses"]["200"],
                at: "GET /sellers/v1/account 200"
            ),
            as: Amazon.SellingPartner.Sellers.GetAccountResponse.self
        )
        #expect(count == 4)
    }
}
