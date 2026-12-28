public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Sandbox_Data_Types

extension Amazon.SellingPartner.VendorDirectFulfillmentSandboxData.Path {
    public struct Transactions: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API
    }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentSandboxData.Path {
    public var transactions: Amazon.SellingPartner.VendorDirectFulfillmentSandboxData.Path.Transactions { .init(contract: contract) }
}
