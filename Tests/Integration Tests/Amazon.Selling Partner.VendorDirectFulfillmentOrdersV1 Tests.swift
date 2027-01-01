import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Orders_V1
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.VendorDirectFulfillmentOrdersV1 Tests` {}

extension `Amazon.Selling Partner.VendorDirectFulfillmentOrdersV1 Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("vendor-direct-fulfillment-orders-api-model/vendorDirectFulfillmentOrdersV1")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/vendor/directFulfillment/orders/v1/purchaseOrders"]["get"]["responses"]["200"],
                at: "GET /vendor/directFulfillment/orders/v1/purchaseOrders 200"
            ),
            as: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.GetOrdersResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/vendor/directFulfillment/orders/v1/purchaseOrders/{purchaseOrderNumber}"]["get"]["responses"]["200"],
                at: "GET /vendor/directFulfillment/orders/v1/purchaseOrders/{purchaseOrderNumber} 200"
            ),
            as: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.GetOrderResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/vendor/directFulfillment/orders/v1/acknowledgements"]["post"]["responses"]["202"],
                at: "POST /vendor/directFulfillment/orders/v1/acknowledgements 202"
            ),
            as: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.SubmitAcknowledgementResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/vendor/directFulfillment/orders/v1/acknowledgements"]["post"]["responses"]["202"],
                at: "POST /vendor/directFulfillment/orders/v1/acknowledgements 202"
            ),
            as: AmazonSellingPartnerVendorDirectFulfillmentOrdersV1Contracts.API.Acknowledgements.Request.Submit.self
        )
        #expect(count == 12)
    }
}
