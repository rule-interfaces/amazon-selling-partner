import Amazon_Selling_Partner_Vendor_Orders
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.VendorOrders Tests` {}

extension `Amazon.Selling Partner.VendorOrders Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("vendor-orders-api-model/vendorOrders")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/vendor/orders/v1/purchaseOrders"]["get"]["responses"]["200"],
                at: "GET /vendor/orders/v1/purchaseOrders 200"
            ),
            as: Amazon.`Selling Partner`.VendorOrders.GetPurchaseOrdersResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/vendor/orders/v1/purchaseOrders/{purchaseOrderNumber}"]["get"]["responses"]["200"],
                at: "GET /vendor/orders/v1/purchaseOrders/{purchaseOrderNumber} 200"
            ),
            as: Amazon.`Selling Partner`.VendorOrders.GetPurchaseOrderResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/vendor/orders/v1/acknowledgements"]["post"]["responses"]["202"],
                at: "POST /vendor/orders/v1/acknowledgements 202"
            ),
            as: Amazon.`Selling Partner`.VendorOrders.SubmitAcknowledgementResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/vendor/orders/v1/acknowledgements"]["post"]["responses"]["202"],
                at: "POST /vendor/orders/v1/acknowledgements 202"
            ),
            as: AmazonSellingPartnerVendorOrdersContracts.API.Acknowledgements.Request.Submit.self
        )
        count += Example.holds(
            Example.replies(
                paths["/vendor/orders/v1/purchaseOrdersStatus"]["get"]["responses"]["200"],
                at: "GET /vendor/orders/v1/purchaseOrdersStatus 200"
            ),
            as: Amazon.`Selling Partner`.VendorOrders.GetPurchaseOrdersStatusResponse.self
        )
        #expect(count == 19)
    }
}
