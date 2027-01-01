import Amazon_Selling_Partner_Listings_Restrictions
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.ListingsRestrictions Tests` {}

extension `Amazon.Selling Partner.ListingsRestrictions Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("listings-restrictions-api-model/listingsRestrictions_2021-08-01")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/listings/2021-08-01/restrictions"]["get"]["responses"]["200"],
                at: "GET /listings/2021-08-01/restrictions 200"
            ),
            as: Amazon.`Selling Partner`.ListingsRestrictions.RestrictionList.self
        )
        #expect(count == 2)
    }
}
