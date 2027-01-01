import Amazon_Selling_Partner_Orders_V0
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.OrdersV0 Tests` {}

extension `Amazon.Selling Partner.OrdersV0 Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("orders-api-model/ordersV0")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/orders/v0/orders/{orderId}/buyerInfo"]["get"]["responses"]["200"],
                at: "GET /orders/v0/orders/{orderId}/buyerInfo 200"
            ),
            as: Amazon.`Selling Partner`.OrdersV0.GetOrderBuyerInfoResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/orders/v0/orders/{orderId}/address"]["get"]["responses"]["200"],
                at: "GET /orders/v0/orders/{orderId}/address 200"
            ),
            as: Amazon.`Selling Partner`.OrdersV0.GetOrderAddressResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/orders/v0/orders/{orderId}/orderItems/buyerInfo"]["get"]["responses"]["200"],
                at: "GET /orders/v0/orders/{orderId}/orderItems/buyerInfo 200"
            ),
            as: Amazon.`Selling Partner`.OrdersV0.GetOrderItemsBuyerInfoResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/orders/v0/orders/{orderId}/orderItems"]["get"]["responses"]["200"],
                at: "GET /orders/v0/orders/{orderId}/orderItems 200"
            ),
            as: Amazon.`Selling Partner`.OrdersV0.GetOrderItemsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/orders/v0/orders/{orderId}/regulatedInfo"]["get"]["responses"]["200"],
                at: "GET /orders/v0/orders/{orderId}/regulatedInfo 200"
            ),
            as: Amazon.`Selling Partner`.OrdersV0.GetOrderRegulatedInfoResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/orders/v0/orders/{orderId}/regulatedInfo"]["patch"]["responses"]["204"],
                at: "PATCH /orders/v0/orders/{orderId}/regulatedInfo 204"
            ),
            as: AmazonSellingPartnerOrdersV0Contracts.API.Orders.RegulatedInfo.Request.Update.self
        )
        count += Example.holds(
            Example.replies(
                paths["/orders/v0/orders"]["get"]["responses"]["200"],
                at: "GET /orders/v0/orders 200"
            ),
            as: Amazon.`Selling Partner`.OrdersV0.GetOrdersResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/orders/v0/orders/{orderId}"]["get"]["responses"]["200"],
                at: "GET /orders/v0/orders/{orderId} 200"
            ),
            as: Amazon.`Selling Partner`.OrdersV0.GetOrderResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/orders/v0/orders/{orderId}/shipmentConfirmation"]["post"]["responses"]["204"],
                at: "POST /orders/v0/orders/{orderId}/shipmentConfirmation 204"
            ),
            as: AmazonSellingPartnerOrdersV0Contracts.API.Orders.Request.ConfirmShipment.self
        )
        #expect(count == 23)
    }
}
