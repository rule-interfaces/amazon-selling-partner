import Amazon_Selling_Partner_Vendor_Transaction_Status
import JSON
import Testing

@Suite struct `Amazon.SellingPartner.VendorTransactionStatus Tests` {}

extension `Amazon.SellingPartner.VendorTransactionStatus Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("vendor-transaction-status-api-model/vendorTransactionStatus")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/vendor/transactions/v1/transactions/{transactionId}"]["get"]["responses"]["200"],
                at: "GET /vendor/transactions/v1/transactions/{transactionId} 200"
            ),
            as: Amazon.SellingPartner.VendorTransactionStatus.GetTransactionResponse.self
        )
        #expect(count == 4)
    }
}
