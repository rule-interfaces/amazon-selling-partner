import Amazon_Selling_Partner_Vendor_Invoices
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.VendorInvoices Tests` {}

extension `Amazon.Selling Partner.VendorInvoices Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("vendor-invoices-api-model/vendorInvoices")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/vendor/payments/v1/invoices"]["post"]["responses"]["202"],
                at: "POST /vendor/payments/v1/invoices 202"
            ),
            as: Amazon.`Selling Partner`.VendorInvoices.SubmitInvoicesResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/vendor/payments/v1/invoices"]["post"]["responses"]["202"],
                at: "POST /vendor/payments/v1/invoices 202"
            ),
            as: AmazonSellingPartnerVendorInvoicesContracts.API.Invoices.Request.Submit.self
        )
        #expect(count == 3)
    }
}
