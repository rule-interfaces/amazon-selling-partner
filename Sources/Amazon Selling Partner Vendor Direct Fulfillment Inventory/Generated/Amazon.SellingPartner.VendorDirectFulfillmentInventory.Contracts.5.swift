public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Inventory_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.VendorDirectFulfillmentInventory.Path {
    public struct Warehouse: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentInventoryContracts.API
        package let warehouseId: String
    }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentInventory.Path {
    public func warehouse(_ warehouseId: String) -> Amazon.SellingPartner.VendorDirectFulfillmentInventory.Path.Warehouse { .init(contract: contract, warehouseId: warehouseId) }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentInventory.Path.Warehouse {
    public func submitItems(
        inventory: Amazon.SellingPartner.VendorDirectFulfillmentInventory.InventoryUpdate? = nil
    ) async throws(Amazon.SellingPartner.VendorDirectFulfillmentInventory.Failure) -> Amazon.SellingPartner.VendorDirectFulfillmentInventory.SubmitInventoryUpdateResponse {
        try await self.contract.warehouses.submitItems(
            warehouseId: self.warehouseId,
            AmazonSellingPartnerVendorDirectFulfillmentInventoryContracts.API.Warehouses.Request.SubmitItems(inventory: inventory)
        ).body
    }

    public func submitItemsReply(
        inventory: Amazon.SellingPartner.VendorDirectFulfillmentInventory.InventoryUpdate? = nil
    ) async throws(Amazon.SellingPartner.VendorDirectFulfillmentInventory.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerVendorDirectFulfillmentInventoryContracts.API.Warehouses.Reply.SubmitItemsHeaders,
            Amazon.SellingPartner.VendorDirectFulfillmentInventory.SubmitInventoryUpdateResponse
        >
    {
        try await self.contract.warehouses.submitItems(
            warehouseId: self.warehouseId,
            AmazonSellingPartnerVendorDirectFulfillmentInventoryContracts.API.Warehouses.Request.SubmitItems(inventory: inventory)
        )
    }
}
