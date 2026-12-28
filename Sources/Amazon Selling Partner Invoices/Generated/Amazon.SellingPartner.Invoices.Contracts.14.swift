public import Amazon_Selling_Partner_Invoices_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Invoices.Path {
    public struct Export: Sendable {
        package let contract: AmazonSellingPartnerInvoicesContracts.API
        package let exportId: String
    }
}

extension Amazon.SellingPartner.Invoices.Path {
    public func export(_ exportId: String) -> Amazon.SellingPartner.Invoices.Path.Export { .init(contract: contract, exportId: exportId) }
}

extension Amazon.SellingPartner.Invoices.Path.Export {
    public func get(warehouseCode: String? = nil) async throws(Amazon.SellingPartner.Invoices.Failure) -> Amazon.SellingPartner.Invoices.GetInvoicesExportResponse {
        try await self.contract.exports.get(exportId: self.exportId, AmazonSellingPartnerInvoicesContracts.API.Exports.Request.GetQuery(warehouseCode: warehouseCode)).body
    }

    public func getReply(
        warehouseCode: String? = nil
    ) async throws(Amazon.SellingPartner.Invoices.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerInvoicesContracts.API.Exports.Reply.GetHeaders, Amazon.SellingPartner.Invoices.GetInvoicesExportResponse>
    {
        try await self.contract.exports.get(exportId: self.exportId, AmazonSellingPartnerInvoicesContracts.API.Exports.Request.GetQuery(warehouseCode: warehouseCode))
    }
}
