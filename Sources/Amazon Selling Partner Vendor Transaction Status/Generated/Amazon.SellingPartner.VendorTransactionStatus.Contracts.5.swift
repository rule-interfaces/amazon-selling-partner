public import Amazon_Selling_Partner_Vendor_Transaction_Status_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.VendorTransactionStatus.Path {
    public struct Transaction: Sendable {
        package let contract: AmazonSellingPartnerVendorTransactionStatusContracts.API
        package let transactionId: String
    }
}

extension Amazon.SellingPartner.VendorTransactionStatus.Path {
    public func transaction(_ transactionId: String) -> Amazon.SellingPartner.VendorTransactionStatus.Path.Transaction { .init(contract: contract, transactionId: transactionId) }
}

extension Amazon.SellingPartner.VendorTransactionStatus.Path.Transaction {
    public func get() async throws(Amazon.SellingPartner.VendorTransactionStatus.Failure) -> Amazon.SellingPartner.VendorTransactionStatus.GetTransactionResponse {
        try await self.contract.transactions.get(transactionId: self.transactionId).body
    }

    public func getReply() async throws(Amazon.SellingPartner.VendorTransactionStatus.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerVendorTransactionStatusContracts.API.Transactions.Reply.GetHeaders, Amazon.SellingPartner.VendorTransactionStatus.GetTransactionResponse>
    {
        try await self.contract.transactions.get(transactionId: self.transactionId)
    }
}
