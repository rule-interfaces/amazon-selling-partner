public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Inventory_Types

extension Amazon.`Selling Partner`.VendorDirectFulfillmentInventory {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentInventoryContracts.API

        public init(_ api: AmazonSellingPartnerVendorDirectFulfillmentInventoryContracts.API) { contract = api }
    }
}
