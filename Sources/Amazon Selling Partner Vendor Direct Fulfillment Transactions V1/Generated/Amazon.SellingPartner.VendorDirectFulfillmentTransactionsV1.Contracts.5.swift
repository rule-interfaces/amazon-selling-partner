public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Transactions_V1_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.VendorDirectFulfillmentTransactionsV1.Path {
    public struct Transaction: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentTransactionsV1Contracts.API
        package let transactionId: String
    }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentTransactionsV1.Path {
    public func transaction(_ transactionId: String) -> Amazon.SellingPartner.VendorDirectFulfillmentTransactionsV1.Path.Transaction { .init(contract: contract, transactionId: transactionId) }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentTransactionsV1.Path.Transaction {
    public func get() async throws(Amazon.SellingPartner.VendorDirectFulfillmentTransactionsV1.Failure) -> Amazon.SellingPartner.VendorDirectFulfillmentTransactionsV1.GetTransactionResponse {
        try await self.contract.transactions.get(transactionId: self.transactionId).body
    }

    public func getReply() async throws(Amazon.SellingPartner.VendorDirectFulfillmentTransactionsV1.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerVendorDirectFulfillmentTransactionsV1Contracts.API.Transactions.Reply.GetHeaders,
            Amazon.SellingPartner.VendorDirectFulfillmentTransactionsV1.GetTransactionResponse
        >
    {
        try await self.contract.transactions.get(transactionId: self.transactionId)
    }
}
