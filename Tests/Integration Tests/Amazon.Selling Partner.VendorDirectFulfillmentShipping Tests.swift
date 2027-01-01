import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Shipping
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.VendorDirectFulfillmentShipping Tests` {}

extension `Amazon.Selling Partner.VendorDirectFulfillmentShipping Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("vendor-direct-fulfillment-shipping-api-model/vendorDirectFulfillmentShipping_2021-12-28")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/vendor/directFulfillment/shipping/2021-12-28/shippingLabels"]["get"]["responses"]["200"],
                at: "GET /vendor/directFulfillment/shipping/2021-12-28/shippingLabels 200"
            ),
            as: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.ShippingLabelList.self
        )
        count += Example.holds(
            Example.replies(
                paths["/vendor/directFulfillment/shipping/2021-12-28/shippingLabels/{purchaseOrderNumber}"]["get"]["responses"]["200"],
                at: "GET /vendor/directFulfillment/shipping/2021-12-28/shippingLabels/{purchaseOrderNumber} 200"
            ),
            as: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.ShippingLabel.self
        )
        count += Example.holds(
            Example.replies(
                paths["/vendor/directFulfillment/shipping/2021-12-28/customerInvoices"]["get"]["responses"]["200"],
                at: "GET /vendor/directFulfillment/shipping/2021-12-28/customerInvoices 200"
            ),
            as: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.CustomerInvoiceList.self
        )
        count += Example.holds(
            Example.replies(
                paths["/vendor/directFulfillment/shipping/2021-12-28/customerInvoices/{purchaseOrderNumber}"]["get"]["responses"]["200"],
                at: "GET /vendor/directFulfillment/shipping/2021-12-28/customerInvoices/{purchaseOrderNumber} 200"
            ),
            as: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.CustomerInvoice.self
        )
        count += Example.holds(
            Example.replies(
                paths["/vendor/directFulfillment/shipping/2021-12-28/packingSlips"]["get"]["responses"]["200"],
                at: "GET /vendor/directFulfillment/shipping/2021-12-28/packingSlips 200"
            ),
            as: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.PackingSlipList.self
        )
        count += Example.holds(
            Example.replies(
                paths["/vendor/directFulfillment/shipping/2021-12-28/packingSlips/{purchaseOrderNumber}"]["get"]["responses"]["200"],
                at: "GET /vendor/directFulfillment/shipping/2021-12-28/packingSlips/{purchaseOrderNumber} 200"
            ),
            as: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.PackingSlip.self
        )
        count += Example.holds(
            Example.replies(
                paths["/vendor/directFulfillment/shipping/2021-12-28/containerLabel"]["post"]["responses"]["200"],
                at: "POST /vendor/directFulfillment/shipping/2021-12-28/containerLabel 200"
            ),
            as: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.CreateContainerLabelResponse.self
        )
        #expect(count == 7)
    }
}
