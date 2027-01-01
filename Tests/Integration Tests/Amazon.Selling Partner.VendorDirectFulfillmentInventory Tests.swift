import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Inventory
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.VendorDirectFulfillmentInventory Tests` {}

extension `Amazon.Selling Partner.VendorDirectFulfillmentInventory Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("vendor-direct-fulfillment-inventory-api-model/vendorDirectFulfillmentInventoryV1")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/vendor/directFulfillment/inventory/v1/warehouses/{warehouseId}/items"]["post"]["responses"]["202"],
                at: "POST /vendor/directFulfillment/inventory/v1/warehouses/{warehouseId}/items 202"
            ),
            as: Amazon.`Selling Partner`.VendorDirectFulfillmentInventory.SubmitInventoryUpdateResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/vendor/directFulfillment/inventory/v1/warehouses/{warehouseId}/items"]["post"]["responses"]["202"],
                at: "POST /vendor/directFulfillment/inventory/v1/warehouses/{warehouseId}/items 202"
            ),
            as: AmazonSellingPartnerVendorDirectFulfillmentInventoryContracts.API.Warehouses.Request.SubmitItems.self
        )
        #expect(count == 3)
    }
}
