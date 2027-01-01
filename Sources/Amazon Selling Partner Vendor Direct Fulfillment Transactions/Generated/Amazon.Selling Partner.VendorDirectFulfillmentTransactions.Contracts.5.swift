public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Transactions_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.VendorDirectFulfillmentTransactions.Path {
    public struct Transaction: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentTransactionsContracts.API
        package let transactionId: String
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentTransactions.Path {
    public func transaction(_ transactionId: String) -> Amazon.`Selling Partner`.VendorDirectFulfillmentTransactions.Path.Transaction { .init(contract: contract, transactionId: transactionId) }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentTransactions.Path.Transaction {
    public func get() async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentTransactions.Failure) -> Amazon.`Selling Partner`.VendorDirectFulfillmentTransactions.TransactionStatus {
        try await self.contract.transactions.get(transactionId: self.transactionId).body
    }

    public func getReply() async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentTransactions.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerVendorDirectFulfillmentTransactionsContracts.API.Transactions.Reply.GetHeaders,
            Amazon.`Selling Partner`.VendorDirectFulfillmentTransactions.TransactionStatus
        >
    {
        try await self.contract.transactions.get(transactionId: self.transactionId)
    }
}
