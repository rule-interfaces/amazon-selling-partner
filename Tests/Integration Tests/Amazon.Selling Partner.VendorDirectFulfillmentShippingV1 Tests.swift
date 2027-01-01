import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Shipping_V1
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.VendorDirectFulfillmentShippingV1 Tests` {}

extension `Amazon.Selling Partner.VendorDirectFulfillmentShippingV1 Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("vendor-direct-fulfillment-shipping-api-model/vendorDirectFulfillmentShippingV1")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/vendor/directFulfillment/shipping/v1/shippingLabels"]["get"]["responses"]["200"],
                at: "GET /vendor/directFulfillment/shipping/v1/shippingLabels 200"
            ),
            as: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.GetShippingLabelListResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/vendor/directFulfillment/shipping/v1/shippingLabels"]["post"]["responses"]["202"],
                at: "POST /vendor/directFulfillment/shipping/v1/shippingLabels 202"
            ),
            as: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.SubmitShippingLabelsResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/vendor/directFulfillment/shipping/v1/shippingLabels"]["post"]["responses"]["202"],
                at: "POST /vendor/directFulfillment/shipping/v1/shippingLabels 202"
            ),
            as: AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels.Request.Submit.self
        )
        count += Example.holds(
            Example.replies(
                paths["/vendor/directFulfillment/shipping/v1/shippingLabels/{purchaseOrderNumber}"]["get"]["responses"]["200"],
                at: "GET /vendor/directFulfillment/shipping/v1/shippingLabels/{purchaseOrderNumber} 200"
            ),
            as: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.GetShippingLabelResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/vendor/directFulfillment/shipping/v1/shipmentConfirmations"]["post"]["responses"]["202"],
                at: "POST /vendor/directFulfillment/shipping/v1/shipmentConfirmations 202"
            ),
            as: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.SubmitShipmentConfirmationsResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/vendor/directFulfillment/shipping/v1/shipmentConfirmations"]["post"]["responses"]["202"],
                at: "POST /vendor/directFulfillment/shipping/v1/shipmentConfirmations 202"
            ),
            as: AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShipmentConfirmations.Request.Submit.self
        )
        count += Example.holds(
            Example.replies(
                paths["/vendor/directFulfillment/shipping/v1/shipmentStatusUpdates"]["post"]["responses"]["202"],
                at: "POST /vendor/directFulfillment/shipping/v1/shipmentStatusUpdates 202"
            ),
            as: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.SubmitShipmentStatusUpdatesResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/vendor/directFulfillment/shipping/v1/shipmentStatusUpdates"]["post"]["responses"]["202"],
                at: "POST /vendor/directFulfillment/shipping/v1/shipmentStatusUpdates 202"
            ),
            as: AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShipmentStatusUpdates.Request.Submit.self
        )
        count += Example.holds(
            Example.replies(
                paths["/vendor/directFulfillment/shipping/v1/customerInvoices"]["get"]["responses"]["200"],
                at: "GET /vendor/directFulfillment/shipping/v1/customerInvoices 200"
            ),
            as: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.GetCustomerInvoicesResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/vendor/directFulfillment/shipping/v1/customerInvoices/{purchaseOrderNumber}"]["get"]["responses"]["200"],
                at: "GET /vendor/directFulfillment/shipping/v1/customerInvoices/{purchaseOrderNumber} 200"
            ),
            as: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.GetCustomerInvoiceResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/vendor/directFulfillment/shipping/v1/packingSlips"]["get"]["responses"]["200"],
                at: "GET /vendor/directFulfillment/shipping/v1/packingSlips 200"
            ),
            as: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.GetPackingSlipListResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/vendor/directFulfillment/shipping/v1/packingSlips/{purchaseOrderNumber}"]["get"]["responses"]["200"],
                at: "GET /vendor/directFulfillment/shipping/v1/packingSlips/{purchaseOrderNumber} 200"
            ),
            as: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.GetPackingSlipResponse.self
        )
        #expect(count == 30)
    }
}
