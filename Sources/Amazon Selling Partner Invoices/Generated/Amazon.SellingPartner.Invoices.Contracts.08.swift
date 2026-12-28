public import Amazon_Selling_Partner_Invoices_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Invoices.Path {
    public struct Attributes: Sendable {
        package let contract: AmazonSellingPartnerInvoicesContracts.API
    }
}

extension Amazon.SellingPartner.Invoices.Path {
    public var attributes: Amazon.SellingPartner.Invoices.Path.Attributes { .init(contract: contract) }
}

extension Amazon.SellingPartner.Invoices.Path.Attributes {
    public func get(marketplaceId: String, warehouseCode: String? = nil) async throws(Amazon.SellingPartner.Invoices.Failure) -> Amazon.SellingPartner.Invoices.GetInvoicesAttributesResponse {
        try await self.contract.attributes.get(AmazonSellingPartnerInvoicesContracts.API.Attributes.Request.GetQuery(marketplaceId: marketplaceId, warehouseCode: warehouseCode)).body
    }

    public func getReply(
        marketplaceId: String,
        warehouseCode: String? = nil
    ) async throws(Amazon.SellingPartner.Invoices.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerInvoicesContracts.API.Attributes.Reply.GetHeaders, Amazon.SellingPartner.Invoices.GetInvoicesAttributesResponse>
    {
        try await self.contract.attributes.get(AmazonSellingPartnerInvoicesContracts.API.Attributes.Request.GetQuery(marketplaceId: marketplaceId, warehouseCode: warehouseCode))
    }
}
