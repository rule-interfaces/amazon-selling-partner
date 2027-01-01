public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Sandbox_Data_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.Path {
    public struct Transaction: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API
        package let transactionId: String
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.Path {
    public func transaction(_ transactionId: String) -> Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.Path.Transaction { .init(contract: contract, transactionId: transactionId) }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.Path.Transaction {
    public func get() async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.Failure) -> Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.TransactionStatus {
        try await self.contract.transactions.get(transactionId: self.transactionId).body
    }

    public func getReply() async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API.Transactions.Reply.GetHeaders,
            Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.TransactionStatus
        >
    {
        try await self.contract.transactions.get(transactionId: self.transactionId)
    }
}
