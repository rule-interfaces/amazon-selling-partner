import Amazon_Selling_Partner_Listings_Items
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.ListingsItems Tests` {}

extension `Amazon.Selling Partner.ListingsItems Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("listings-items-api-model/listingsItems_2021-08-01")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/listings/2021-08-01/items/{sellerId}/{sku}"]["get"]["responses"]["200"],
                at: "GET /listings/2021-08-01/items/{sellerId}/{sku} 200"
            ),
            as: Amazon.`Selling Partner`.ListingsItems.Item.self
        )
        count += Example.holds(
            Example.replies(
                paths["/listings/2021-08-01/items/{sellerId}/{sku}"]["put"]["responses"]["200"],
                at: "PUT /listings/2021-08-01/items/{sellerId}/{sku} 200"
            ),
            as: Amazon.`Selling Partner`.ListingsItems.ListingsItemSubmissionResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/listings/2021-08-01/items/{sellerId}/{sku}"]["put"]["responses"]["200"],
                at: "PUT /listings/2021-08-01/items/{sellerId}/{sku} 200"
            ),
            as: AmazonSellingPartnerListingsItemsContracts.API.Items.Request.Replace.self
        )
        count += Example.holds(
            Example.replies(
                paths["/listings/2021-08-01/items/{sellerId}/{sku}"]["patch"]["responses"]["200"],
                at: "PATCH /listings/2021-08-01/items/{sellerId}/{sku} 200"
            ),
            as: Amazon.`Selling Partner`.ListingsItems.ListingsItemSubmissionResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/listings/2021-08-01/items/{sellerId}/{sku}"]["patch"]["responses"]["200"],
                at: "PATCH /listings/2021-08-01/items/{sellerId}/{sku} 200"
            ),
            as: AmazonSellingPartnerListingsItemsContracts.API.Items.Request.Update.self
        )
        count += Example.holds(
            Example.replies(
                paths["/listings/2021-08-01/items/{sellerId}/{sku}"]["delete"]["responses"]["200"],
                at: "DELETE /listings/2021-08-01/items/{sellerId}/{sku} 200"
            ),
            as: Amazon.`Selling Partner`.ListingsItems.ListingsItemSubmissionResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/listings/2021-08-01/items/{sellerId}"]["get"]["responses"]["200"],
                at: "GET /listings/2021-08-01/items/{sellerId} 200"
            ),
            as: Amazon.`Selling Partner`.ListingsItems.ItemSearchResults.self
        )
        #expect(count == 14)
    }
}
