import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Payments
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.VendorDirectFulfillmentPayments Tests` {}

extension `Amazon.Selling Partner.VendorDirectFulfillmentPayments Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("vendor-direct-fulfillment-payments-api-model/vendorDirectFulfillmentPaymentsV1")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/vendor/directFulfillment/payments/v1/invoices"]["post"]["responses"]["202"],
                at: "POST /vendor/directFulfillment/payments/v1/invoices 202"
            ),
            as: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.SubmitInvoiceResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/vendor/directFulfillment/payments/v1/invoices"]["post"]["responses"]["202"],
                at: "POST /vendor/directFulfillment/payments/v1/invoices 202"
            ),
            as: AmazonSellingPartnerVendorDirectFulfillmentPaymentsContracts.API.Invoices.Request.Submit.self
        )
        #expect(count == 3)
    }
}
