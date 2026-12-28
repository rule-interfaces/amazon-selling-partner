public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Inventory_Types

extension Amazon.SellingPartner.VendorDirectFulfillmentInventory.Path {
    public struct Warehouses: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentInventoryContracts.API
    }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentInventory.Path {
    public var warehouses: Amazon.SellingPartner.VendorDirectFulfillmentInventory.Path.Warehouses { .init(contract: contract) }
}
