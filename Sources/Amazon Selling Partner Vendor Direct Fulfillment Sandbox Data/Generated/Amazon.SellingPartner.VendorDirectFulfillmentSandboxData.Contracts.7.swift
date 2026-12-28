public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Sandbox_Data_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.VendorDirectFulfillmentSandboxData.Path {
    public struct Transaction: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API
        package let transactionId: String
    }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentSandboxData.Path {
    public func transaction(_ transactionId: String) -> Amazon.SellingPartner.VendorDirectFulfillmentSandboxData.Path.Transaction { .init(contract: contract, transactionId: transactionId) }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentSandboxData.Path.Transaction {
    public func get() async throws(Amazon.SellingPartner.VendorDirectFulfillmentSandboxData.Failure) -> Amazon.SellingPartner.VendorDirectFulfillmentSandboxData.TransactionStatus {
        try await self.contract.transactions.get(transactionId: self.transactionId).body
    }

    public func getReply() async throws(Amazon.SellingPartner.VendorDirectFulfillmentSandboxData.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API.Transactions.Reply.GetHeaders,
            Amazon.SellingPartner.VendorDirectFulfillmentSandboxData.TransactionStatus
        >
    {
        try await self.contract.transactions.get(transactionId: self.transactionId)
    }
}
