import Amazon_Selling_Partner_Supply_Sources
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.SupplySources Tests` {}

extension `Amazon.Selling Partner.SupplySources Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("supply-sources-api-model/supplySources_2020-07-01")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/supplySources/2020-07-01/supplySources"]["get"]["responses"]["200"],
                at: "GET /supplySources/2020-07-01/supplySources 200"
            ),
            as: Amazon.`Selling Partner`.SupplySources.GetSupplySourcesResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/supplySources/2020-07-01/supplySources"]["post"]["responses"]["200"],
                at: "POST /supplySources/2020-07-01/supplySources 200"
            ),
            as: Amazon.`Selling Partner`.SupplySources.CreateSupplySourceResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/supplySources/2020-07-01/supplySources/{supplySourceId}"]["get"]["responses"]["200"],
                at: "GET /supplySources/2020-07-01/supplySources/{supplySourceId} 200"
            ),
            as: Amazon.`Selling Partner`.SupplySources.SupplySource.self
        )
        #expect(count == 3)
    }
}
