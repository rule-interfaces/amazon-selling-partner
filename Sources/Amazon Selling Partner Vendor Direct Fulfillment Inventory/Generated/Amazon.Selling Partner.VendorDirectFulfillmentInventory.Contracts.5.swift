public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Inventory_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.VendorDirectFulfillmentInventory.Path {
    public struct Warehouse: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentInventoryContracts.API
        package let warehouseId: String
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentInventory.Path {
    public func warehouse(_ warehouseId: String) -> Amazon.`Selling Partner`.VendorDirectFulfillmentInventory.Path.Warehouse { .init(contract: contract, warehouseId: warehouseId) }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentInventory.Path.Warehouse {
    public func submitItems(
        inventory: Amazon.`Selling Partner`.VendorDirectFulfillmentInventory.InventoryUpdate? = nil
    ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentInventory.Failure) -> Amazon.`Selling Partner`.VendorDirectFulfillmentInventory.SubmitInventoryUpdateResponse {
        try await self.contract.warehouses.submitItems(
            warehouseId: self.warehouseId,
            AmazonSellingPartnerVendorDirectFulfillmentInventoryContracts.API.Warehouses.Request.SubmitItems(inventory: inventory)
        ).body
    }

    public func submitItemsReply(
        inventory: Amazon.`Selling Partner`.VendorDirectFulfillmentInventory.InventoryUpdate? = nil
    ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentInventory.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerVendorDirectFulfillmentInventoryContracts.API.Warehouses.Reply.SubmitItemsHeaders,
            Amazon.`Selling Partner`.VendorDirectFulfillmentInventory.SubmitInventoryUpdateResponse
        >
    {
        try await self.contract.warehouses.submitItems(
            warehouseId: self.warehouseId,
            AmazonSellingPartnerVendorDirectFulfillmentInventoryContracts.API.Warehouses.Request.SubmitItems(inventory: inventory)
        )
    }
}
