public import Amazon_Selling_Partner_FBA_Inventory_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.FBAInventory.Path {
    public struct Item: Sendable {
        package let contract: AmazonSellingPartnerFBAInventoryContracts.API
        package let sellerSku: String
    }
}

extension Amazon.SellingPartner.FBAInventory.Path {
    public func item(_ sellerSku: String) -> Amazon.SellingPartner.FBAInventory.Path.Item { .init(contract: contract, sellerSku: sellerSku) }
}

extension Amazon.SellingPartner.FBAInventory.Path.Item {
    public func delete(marketplaceId: String) async throws(Amazon.SellingPartner.FBAInventory.Failure) -> Amazon.SellingPartner.FBAInventory.DeleteInventoryItemResponse {
        try await self.contract.items.delete(sellerSku: self.sellerSku, AmazonSellingPartnerFBAInventoryContracts.API.Items.Request.DeleteQuery(marketplaceId: marketplaceId)).body
    }

    public func deleteReply(
        marketplaceId: String
    ) async throws(Amazon.SellingPartner.FBAInventory.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFBAInventoryContracts.API.Items.Reply.DeleteHeaders, Amazon.SellingPartner.FBAInventory.DeleteInventoryItemResponse>
    {
        try await self.contract.items.delete(sellerSku: self.sellerSku, AmazonSellingPartnerFBAInventoryContracts.API.Items.Request.DeleteQuery(marketplaceId: marketplaceId))
    }
}
