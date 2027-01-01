import Amazon_Selling_Partner_Fulfillment_Outbound
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.FulfillmentOutbound Tests` {}

extension `Amazon.Selling Partner.FulfillmentOutbound Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("fulfillment-outbound-api-model/fulfillmentOutbound_2026-07-04")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/fulfillment/outbound/2026-07-04/previews"]["post"]["responses"]["200"],
                at: "POST /fulfillment/outbound/2026-07-04/previews 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentOutbound.GetOrderPreviewResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/fulfillment/outbound/2026-07-04/offers"]["post"]["responses"]["200"],
                at: "POST /fulfillment/outbound/2026-07-04/offers 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentOutbound.GetOffersResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/fulfillment/outbound/2026-07-04/orders/{orderId}"]["get"]["responses"]["200"],
                at: "GET /fulfillment/outbound/2026-07-04/orders/{orderId} 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentOutbound.GetOrderResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/fulfillment/outbound/2026-07-04/orders"]["get"]["responses"]["200"],
                at: "GET /fulfillment/outbound/2026-07-04/orders 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentOutbound.ListOrdersResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/fulfillment/outbound/2026-07-04/orders"]["post"]["responses"]["200"],
                at: "POST /fulfillment/outbound/2026-07-04/orders 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentOutbound.CreateOrderResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/fulfillment/outbound/2026-07-04/orders"]["post"]["responses"]["202"],
                at: "POST /fulfillment/outbound/2026-07-04/orders 202"
            ),
            as: Amazon.`Selling Partner`.FulfillmentOutbound.CreateOrderAcceptedResponse.self
        )
        #expect(count == 6)
    }
}
