public import Amazon_Selling_Partner_Invoices_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Invoices.Path {
    public struct Attributes: Sendable {
        package let contract: AmazonSellingPartnerInvoicesContracts.API
    }
}

extension Amazon.`Selling Partner`.Invoices.Path {
    public var attributes: Amazon.`Selling Partner`.Invoices.Path.Attributes { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.Invoices.Path.Attributes {
    public func get(marketplaceId: String, warehouseCode: String? = nil) async throws(Amazon.`Selling Partner`.Invoices.Failure) -> Amazon.`Selling Partner`.Invoices.GetInvoicesAttributesResponse {
        try await self.contract.attributes.get(AmazonSellingPartnerInvoicesContracts.API.Attributes.Request.GetQuery(marketplaceId: marketplaceId, warehouseCode: warehouseCode)).body
    }

    public func getReply(
        marketplaceId: String,
        warehouseCode: String? = nil
    ) async throws(Amazon.`Selling Partner`.Invoices.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerInvoicesContracts.API.Attributes.Reply.GetHeaders, Amazon.`Selling Partner`.Invoices.GetInvoicesAttributesResponse>
    {
        try await self.contract.attributes.get(AmazonSellingPartnerInvoicesContracts.API.Attributes.Request.GetQuery(marketplaceId: marketplaceId, warehouseCode: warehouseCode))
    }
}
