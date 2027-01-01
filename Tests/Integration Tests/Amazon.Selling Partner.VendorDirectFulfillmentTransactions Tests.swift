import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Transactions
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.VendorDirectFulfillmentTransactions Tests` {}

extension `Amazon.Selling Partner.VendorDirectFulfillmentTransactions Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("vendor-direct-fulfillment-transactions-api-model/vendorDirectFulfillmentTransactions_2021-12-28")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/vendor/directFulfillment/transactions/2021-12-28/transactions/{transactionId}"]["get"]["responses"]["200"],
                at: "GET /vendor/directFulfillment/transactions/2021-12-28/transactions/{transactionId} 200"
            ),
            as: Amazon.`Selling Partner`.VendorDirectFulfillmentTransactions.TransactionStatus.self
        )
        #expect(count == 1)
    }
}
