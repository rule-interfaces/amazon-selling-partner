import Amazon_Selling_Partner_Invoices
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.Invoices Tests` {}

extension `Amazon.Selling Partner.Invoices Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("invoices-api-model/InvoicesApiModel_2024-06-19")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/tax/invoices/2024-06-19/attributes"]["get"]["responses"]["200"],
                at: "GET /tax/invoices/2024-06-19/attributes 200"
            ),
            as: Amazon.`Selling Partner`.Invoices.GetInvoicesAttributesResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/tax/invoices/2024-06-19/documents/{invoicesDocumentId}"]["get"]["responses"]["200"],
                at: "GET /tax/invoices/2024-06-19/documents/{invoicesDocumentId} 200"
            ),
            as: Amazon.`Selling Partner`.Invoices.GetInvoicesDocumentResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/tax/invoices/2024-06-19/exports"]["get"]["responses"]["200"],
                at: "GET /tax/invoices/2024-06-19/exports 200"
            ),
            as: Amazon.`Selling Partner`.Invoices.GetInvoicesExportsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/tax/invoices/2024-06-19/exports"]["post"]["responses"]["202"],
                at: "POST /tax/invoices/2024-06-19/exports 202"
            ),
            as: Amazon.`Selling Partner`.Invoices.ExportInvoicesResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/tax/invoices/2024-06-19/exports"]["post"]["responses"]["202"],
                at: "POST /tax/invoices/2024-06-19/exports 202"
            ),
            as: AmazonSellingPartnerInvoicesContracts.API.Exports.Request.Create.self
        )
        count += Example.holds(
            Example.replies(
                paths["/tax/invoices/2024-06-19/exports/{exportId}"]["get"]["responses"]["200"],
                at: "GET /tax/invoices/2024-06-19/exports/{exportId} 200"
            ),
            as: Amazon.`Selling Partner`.Invoices.GetInvoicesExportResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/tax/invoices/2024-06-19/governmentInvoiceRequests"]["get"]["responses"]["200"],
                at: "GET /tax/invoices/2024-06-19/governmentInvoiceRequests 200"
            ),
            as: Amazon.`Selling Partner`.Invoices.GovernmentInvoiceStatusResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/tax/invoices/2024-06-19/governmentInvoiceRequests"]["post"]["responses"]["204"],
                at: "POST /tax/invoices/2024-06-19/governmentInvoiceRequests 204"
            ),
            as: AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Request.Create.self
        )
        count += Example.holds(
            Example.replies(
                paths["/tax/invoices/2024-06-19/governmentInvoiceRequests/{shipmentId}"]["get"]["responses"]["200"],
                at: "GET /tax/invoices/2024-06-19/governmentInvoiceRequests/{shipmentId} 200"
            ),
            as: Amazon.`Selling Partner`.Invoices.GovtInvoiceDocumentResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/tax/invoices/2024-06-19/invoices"]["get"]["responses"]["200"],
                at: "GET /tax/invoices/2024-06-19/invoices 200"
            ),
            as: Amazon.`Selling Partner`.Invoices.GetInvoicesResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/tax/invoices/2024-06-19/invoices/{invoiceId}"]["get"]["responses"]["200"],
                at: "GET /tax/invoices/2024-06-19/invoices/{invoiceId} 200"
            ),
            as: Amazon.`Selling Partner`.Invoices.GetInvoiceResponse.self
        )
        #expect(count == 19)
    }
}
