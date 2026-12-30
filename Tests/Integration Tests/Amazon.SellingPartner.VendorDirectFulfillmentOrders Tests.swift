import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Orders
import JSON
import Testing

@Suite struct `Amazon.SellingPartner.VendorDirectFulfillmentOrders Tests` {}

extension `Amazon.SellingPartner.VendorDirectFulfillmentOrders Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("vendor-direct-fulfillment-orders-api-model/vendorDirectFulfillmentOrders_2021-12-28")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/vendor/directFulfillment/orders/2021-12-28/purchaseOrders"]["get"]["responses"]["200"],
                at: "GET /vendor/directFulfillment/orders/2021-12-28/purchaseOrders 200"
            ),
            as: Amazon.SellingPartner.VendorDirectFulfillmentOrders.OrderList.self
        )
        count += Example.holds(
            Example.replies(
                paths["/vendor/directFulfillment/orders/2021-12-28/purchaseOrders/{purchaseOrderNumber}"]["get"]["responses"]["200"],
                at: "GET /vendor/directFulfillment/orders/2021-12-28/purchaseOrders/{purchaseOrderNumber} 200"
            ),
            as: Amazon.SellingPartner.VendorDirectFulfillmentOrders.Order.self
        )
        #expect(count == 2)
    }
}
