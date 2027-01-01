public import Amazon_Selling_Partner_Vendor_Transaction_Status_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.VendorTransactionStatus.Path {
    public struct Transaction: Sendable {
        package let contract: AmazonSellingPartnerVendorTransactionStatusContracts.API
        package let transactionId: String
    }
}

extension Amazon.`Selling Partner`.VendorTransactionStatus.Path {
    public func transaction(_ transactionId: String) -> Amazon.`Selling Partner`.VendorTransactionStatus.Path.Transaction { .init(contract: contract, transactionId: transactionId) }
}

extension Amazon.`Selling Partner`.VendorTransactionStatus.Path.Transaction {
    public func get() async throws(Amazon.`Selling Partner`.VendorTransactionStatus.Failure) -> Amazon.`Selling Partner`.VendorTransactionStatus.GetTransactionResponse {
        try await self.contract.transactions.get(transactionId: self.transactionId).body
    }

    public func getReply() async throws(Amazon.`Selling Partner`.VendorTransactionStatus.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerVendorTransactionStatusContracts.API.Transactions.Reply.GetHeaders, Amazon.`Selling Partner`.VendorTransactionStatus.GetTransactionResponse>
    {
        try await self.contract.transactions.get(transactionId: self.transactionId)
    }
}
