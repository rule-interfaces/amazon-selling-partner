import Amazon_Selling_Partner_Listings_Items_V2020
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.ListingsItemsV2020 Tests` {}

extension `Amazon.Selling Partner.ListingsItemsV2020 Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("listings-items-api-model/listingsItems_2020-09-01")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/listings/2020-09-01/items/{sellerId}/{sku}"]["put"]["responses"]["200"],
                at: "PUT /listings/2020-09-01/items/{sellerId}/{sku} 200"
            ),
            as: Amazon.`Selling Partner`.ListingsItemsV2020.ListingsItemSubmissionResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/listings/2020-09-01/items/{sellerId}/{sku}"]["put"]["responses"]["200"],
                at: "PUT /listings/2020-09-01/items/{sellerId}/{sku} 200"
            ),
            as: AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request.Replace.self
        )
        count += Example.holds(
            Example.replies(
                paths["/listings/2020-09-01/items/{sellerId}/{sku}"]["patch"]["responses"]["200"],
                at: "PATCH /listings/2020-09-01/items/{sellerId}/{sku} 200"
            ),
            as: Amazon.`Selling Partner`.ListingsItemsV2020.ListingsItemSubmissionResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/listings/2020-09-01/items/{sellerId}/{sku}"]["patch"]["responses"]["200"],
                at: "PATCH /listings/2020-09-01/items/{sellerId}/{sku} 200"
            ),
            as: AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request.Update.self
        )
        count += Example.holds(
            Example.replies(
                paths["/listings/2020-09-01/items/{sellerId}/{sku}"]["delete"]["responses"]["200"],
                at: "DELETE /listings/2020-09-01/items/{sellerId}/{sku} 200"
            ),
            as: Amazon.`Selling Partner`.ListingsItemsV2020.ListingsItemSubmissionResponse.self
        )
        #expect(count == 6)
    }
}
