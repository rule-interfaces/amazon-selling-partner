public import Amazon_Selling_Partner_Invoices_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Invoices.Path {
    public struct Export: Sendable {
        package let contract: AmazonSellingPartnerInvoicesContracts.API
        package let exportId: String
    }
}

extension Amazon.`Selling Partner`.Invoices.Path {
    public func export(_ exportId: String) -> Amazon.`Selling Partner`.Invoices.Path.Export { .init(contract: contract, exportId: exportId) }
}

extension Amazon.`Selling Partner`.Invoices.Path.Export {
    public func get(warehouseCode: String? = nil) async throws(Amazon.`Selling Partner`.Invoices.Failure) -> Amazon.`Selling Partner`.Invoices.GetInvoicesExportResponse {
        try await self.contract.exports.get(exportId: self.exportId, AmazonSellingPartnerInvoicesContracts.API.Exports.Request.GetQuery(warehouseCode: warehouseCode)).body
    }

    public func getReply(
        warehouseCode: String? = nil
    ) async throws(Amazon.`Selling Partner`.Invoices.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerInvoicesContracts.API.Exports.Reply.GetHeaders, Amazon.`Selling Partner`.Invoices.GetInvoicesExportResponse>
    {
        try await self.contract.exports.get(exportId: self.exportId, AmazonSellingPartnerInvoicesContracts.API.Exports.Request.GetQuery(warehouseCode: warehouseCode))
    }
}
