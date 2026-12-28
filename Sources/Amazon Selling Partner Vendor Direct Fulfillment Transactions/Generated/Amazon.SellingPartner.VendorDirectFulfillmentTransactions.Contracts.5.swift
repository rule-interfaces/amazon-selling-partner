public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Transactions_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.VendorDirectFulfillmentTransactions.Path {
    public struct Transaction: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentTransactionsContracts.API
        package let transactionId: String
    }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentTransactions.Path {
    public func transaction(_ transactionId: String) -> Amazon.SellingPartner.VendorDirectFulfillmentTransactions.Path.Transaction { .init(contract: contract, transactionId: transactionId) }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentTransactions.Path.Transaction {
    public func get() async throws(Amazon.SellingPartner.VendorDirectFulfillmentTransactions.Failure) -> Amazon.SellingPartner.VendorDirectFulfillmentTransactions.TransactionStatus {
        try await self.contract.transactions.get(transactionId: self.transactionId).body
    }

    public func getReply() async throws(Amazon.SellingPartner.VendorDirectFulfillmentTransactions.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerVendorDirectFulfillmentTransactionsContracts.API.Transactions.Reply.GetHeaders,
            Amazon.SellingPartner.VendorDirectFulfillmentTransactions.TransactionStatus
        >
    {
        try await self.contract.transactions.get(transactionId: self.transactionId)
    }
}
