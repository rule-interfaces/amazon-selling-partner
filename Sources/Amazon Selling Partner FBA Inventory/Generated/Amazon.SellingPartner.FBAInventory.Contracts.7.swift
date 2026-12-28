public import Amazon_Selling_Partner_FBA_Inventory_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.FBAInventory.Path {
    public struct Items: Sendable {
        package let contract: AmazonSellingPartnerFBAInventoryContracts.API
    }
}

extension Amazon.SellingPartner.FBAInventory.Path {
    public var items: Amazon.SellingPartner.FBAInventory.Path.Items { .init(contract: contract) }
}

extension Amazon.SellingPartner.FBAInventory.Path.Items {
    public func create(
        sellerSku: String,
        marketplaceId: String,
        productName: String
    ) async throws(Amazon.SellingPartner.FBAInventory.Failure) -> Amazon.SellingPartner.FBAInventory.CreateInventoryItemResponse {
        try await self.contract.items.create(AmazonSellingPartnerFBAInventoryContracts.API.Items.Request.Create(sellerSku: sellerSku, marketplaceId: marketplaceId, productName: productName)).body
    }

    public func createReply(
        sellerSku: String,
        marketplaceId: String,
        productName: String
    ) async throws(Amazon.SellingPartner.FBAInventory.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFBAInventoryContracts.API.Items.Reply.CreateHeaders, Amazon.SellingPartner.FBAInventory.CreateInventoryItemResponse>
    {
        try await self.contract.items.create(AmazonSellingPartnerFBAInventoryContracts.API.Items.Request.Create(sellerSku: sellerSku, marketplaceId: marketplaceId, productName: productName))
    }
}
