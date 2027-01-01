import Amazon_Selling_Partner_Orders
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.Orders Tests` {}

extension `Amazon.Selling Partner.Orders Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("orders-api-model/orders_2026-01-01")["paths"]
        var count = 0
        count += Example.holds(
            Example.requests(
                paths["/orders/2026-01-01/orders/{orderId}/cancellation"]["put"]["responses"]["202"],
                at: "PUT /orders/2026-01-01/orders/{orderId}/cancellation 202"
            ),
            as: AmazonSellingPartnerOrdersContracts.API.Orders.Cancellation.RequestValues.CallAsFunction.self
        )
        count += Example.holds(
            Example.replies(
                paths["/orders/2026-01-01/orders"]["get"]["responses"]["200"],
                at: "GET /orders/2026-01-01/orders 200"
            ),
            as: Amazon.`Selling Partner`.Orders.SearchOrdersResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/orders/2026-01-01/orders/{orderId}"]["get"]["responses"]["200"],
                at: "GET /orders/2026-01-01/orders/{orderId} 200"
            ),
            as: Amazon.`Selling Partner`.Orders.GetOrderResponse.self
        )
        #expect(count == 9)
    }
}
