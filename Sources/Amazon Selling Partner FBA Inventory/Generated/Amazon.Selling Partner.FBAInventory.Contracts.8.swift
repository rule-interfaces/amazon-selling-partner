public import Amazon_Selling_Partner_FBA_Inventory_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FBAInventory.Path.Items {
    public struct Inventory: Sendable {
        package let contract: AmazonSellingPartnerFBAInventoryContracts.API
    }
}

extension Amazon.`Selling Partner`.FBAInventory.Path.Items {
    public var inventory: Amazon.`Selling Partner`.FBAInventory.Path.Items.Inventory { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.FBAInventory.Path.Items.Inventory {
    public func add(
        xAmznIdempotencyToken: String,
        inventoryItems: [Amazon.`Selling Partner`.FBAInventory.InventoryItem]? = nil
    ) async throws(Amazon.`Selling Partner`.FBAInventory.Failure) -> Amazon.`Selling Partner`.FBAInventory.AddInventoryResponse {
        try await self.contract.items.inventory.add(
            AmazonSellingPartnerFBAInventoryContracts.API.Items.Inventory.Request.AddHeaders(xAmznIdempotencyToken: xAmznIdempotencyToken),
            AmazonSellingPartnerFBAInventoryContracts.API.Items.Inventory.Request.Add(inventoryItems: inventoryItems)
        ).body
    }

    public func addReply(
        xAmznIdempotencyToken: String,
        inventoryItems: [Amazon.`Selling Partner`.FBAInventory.InventoryItem]? = nil
    ) async throws(Amazon.`Selling Partner`.FBAInventory.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFBAInventoryContracts.API.Items.Inventory.Reply.AddHeaders, Amazon.`Selling Partner`.FBAInventory.AddInventoryResponse>
    {
        try await self.contract.items.inventory.add(
            AmazonSellingPartnerFBAInventoryContracts.API.Items.Inventory.Request.AddHeaders(xAmznIdempotencyToken: xAmznIdempotencyToken),
            AmazonSellingPartnerFBAInventoryContracts.API.Items.Inventory.Request.Add(inventoryItems: inventoryItems)
        )
    }
}
