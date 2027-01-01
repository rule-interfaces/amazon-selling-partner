import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Transactions_V1
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.VendorDirectFulfillmentTransactionsV1 Tests` {}

extension `Amazon.Selling Partner.VendorDirectFulfillmentTransactionsV1 Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("vendor-direct-fulfillment-transactions-api-model/vendorDirectFulfillmentTransactionsV1")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/vendor/directFulfillment/transactions/v1/transactions/{transactionId}"]["get"]["responses"]["200"],
                at: "GET /vendor/directFulfillment/transactions/v1/transactions/{transactionId} 200"
            ),
            as: Amazon.`Selling Partner`.VendorDirectFulfillmentTransactionsV1.GetTransactionResponse.self
        )
        #expect(count == 4)
    }
}
