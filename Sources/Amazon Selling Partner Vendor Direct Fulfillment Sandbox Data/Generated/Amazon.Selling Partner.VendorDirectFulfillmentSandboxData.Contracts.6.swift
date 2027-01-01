public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Sandbox_Data_Types

extension Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.Path {
    public struct Transactions: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.Path {
    public var transactions: Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.Path.Transactions { .init(contract: contract) }
}
