public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Sandbox_Data_Types

extension Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API

        public init(_ api: AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API) { contract = api }
    }
}
