import Amazon_Selling_Partner_Catalog_Items_V2020
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.CatalogItemsV2020 Tests` {}

extension `Amazon.Selling Partner.CatalogItemsV2020 Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("catalog-items-api-model/catalogItems_2020-12-01")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/catalog/2020-12-01/items"]["get"]["responses"]["200"],
                at: "GET /catalog/2020-12-01/items 200"
            ),
            as: Amazon.`Selling Partner`.CatalogItemsV2020.ItemSearchResults.self
        )
        count += Example.holds(
            Example.replies(
                paths["/catalog/2020-12-01/items/{asin}"]["get"]["responses"]["200"],
                at: "GET /catalog/2020-12-01/items/{asin} 200"
            ),
            as: Amazon.`Selling Partner`.CatalogItemsV2020.Item.self
        )
        #expect(count == 4)
    }
}
