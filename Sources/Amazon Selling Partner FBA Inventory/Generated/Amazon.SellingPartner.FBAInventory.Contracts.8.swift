public import Amazon_Selling_Partner_FBA_Inventory_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.FBAInventory.Path.Items {
    public struct Inventory: Sendable {
        package let contract: AmazonSellingPartnerFBAInventoryContracts.API
    }
}

extension Amazon.SellingPartner.FBAInventory.Path.Items {
    public var inventory: Amazon.SellingPartner.FBAInventory.Path.Items.Inventory { .init(contract: contract) }
}

extension Amazon.SellingPartner.FBAInventory.Path.Items.Inventory {
    public func add(
        _ headers: AmazonSellingPartnerFBAInventoryContracts.API.Items.Inventory.Request.AddHeaders,
        _ request: AmazonSellingPartnerFBAInventoryContracts.API.Items.Inventory.Request.Add
    ) async throws(Amazon.SellingPartner.FBAInventory.Failure) -> Amazon.SellingPartner.FBAInventory.AddInventoryResponse {
        try await self.contract.items.inventory.add(headers, request).body
    }

    public func addReply(
        _ headers: AmazonSellingPartnerFBAInventoryContracts.API.Items.Inventory.Request.AddHeaders,
        _ request: AmazonSellingPartnerFBAInventoryContracts.API.Items.Inventory.Request.Add
    ) async throws(Amazon.SellingPartner.FBAInventory.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFBAInventoryContracts.API.Items.Inventory.Reply.AddHeaders, Amazon.SellingPartner.FBAInventory.AddInventoryResponse>
    {
        try await self.contract.items.inventory.add(headers, request)
    }
}
