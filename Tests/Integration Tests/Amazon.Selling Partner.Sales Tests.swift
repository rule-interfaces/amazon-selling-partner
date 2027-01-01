import Amazon_Selling_Partner_Sales
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.Sales Tests` {}

extension `Amazon.Selling Partner.Sales Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("sales-api-model/sales")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/sales/v1/orderMetrics"]["get"]["responses"]["200"],
                at: "GET /sales/v1/orderMetrics 200"
            ),
            as: Amazon.`Selling Partner`.Sales.GetOrderMetricsResponse.self
        )
        #expect(count == 5)
    }
}
