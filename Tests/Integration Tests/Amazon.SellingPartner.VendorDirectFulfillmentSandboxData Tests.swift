import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Sandbox_Data
import JSON
import Testing

@Suite struct `Amazon.SellingPartner.VendorDirectFulfillmentSandboxData Tests` {}

extension `Amazon.SellingPartner.VendorDirectFulfillmentSandboxData Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("vendor-direct-fulfillment-sandbox-test-data-api-model/vendorDirectFulfillmentSandboxData_2021-10-28")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/vendor/directFulfillment/sandbox/2021-10-28/transactions/{transactionId}"]["get"]["responses"]["200"],
                at: "GET /vendor/directFulfillment/sandbox/2021-10-28/transactions/{transactionId} 200"
            ),
            as: Amazon.SellingPartner.VendorDirectFulfillmentSandboxData.TransactionStatus.self
        )
        #expect(count == 1)
    }
}
