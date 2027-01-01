public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Inventory_Types

extension Amazon.`Selling Partner`.VendorDirectFulfillmentInventory.Path {
    public struct Warehouses: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentInventoryContracts.API
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentInventory.Path {
    public var warehouses: Amazon.`Selling Partner`.VendorDirectFulfillmentInventory.Path.Warehouses { .init(contract: contract) }
}
