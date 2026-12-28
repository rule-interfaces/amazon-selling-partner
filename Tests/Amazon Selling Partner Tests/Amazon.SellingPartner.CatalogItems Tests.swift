import Amazon_Selling_Partner_Catalog_Items
import JSON
import Testing

@Suite struct `Amazon.SellingPartner.CatalogItems Tests` {}

extension `Amazon.SellingPartner.CatalogItems Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("catalog-items-api-model/catalogItems_2022-04-01")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/catalog/2022-04-01/items"]["get"]["responses"]["200"],
                at: "GET /catalog/2022-04-01/items 200"
            ),
            as: Amazon.SellingPartner.CatalogItems.ItemSearchResults.self
        )
        count += Example.holds(
            Example.replies(
                paths["/catalog/2022-04-01/items/{asin}"]["get"]["responses"]["200"],
                at: "GET /catalog/2022-04-01/items/{asin} 200"
            ),
            as: Amazon.SellingPartner.CatalogItems.Item.self
        )
        #expect(count == 4)
    }
}
