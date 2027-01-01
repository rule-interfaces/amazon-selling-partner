import Amazon_Selling_Partner_Product_Type_Definitions
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.ProductTypeDefinitions Tests` {}

extension `Amazon.Selling Partner.ProductTypeDefinitions Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("product-type-definitions-api-model/definitionsProductTypes_2020-09-01")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/definitions/2020-09-01/productTypes"]["get"]["responses"]["200"],
                at: "GET /definitions/2020-09-01/productTypes 200"
            ),
            as: Amazon.`Selling Partner`.ProductTypeDefinitions.ProductTypeList.self
        )
        count += Example.holds(
            Example.replies(
                paths["/definitions/2020-09-01/productTypes/{productType}"]["get"]["responses"]["200"],
                at: "GET /definitions/2020-09-01/productTypes/{productType} 200"
            ),
            as: Amazon.`Selling Partner`.ProductTypeDefinitions.ProductTypeDefinition.self
        )
        #expect(count == 4)
    }
}
