import Amazon_Selling_Partner_Finances_Invoices
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.FinancesInvoices Tests` {}

extension `Amazon.Selling Partner.FinancesInvoices Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("finances-api-model/financesInvoices_2026-06-25")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/finances/invoices/2026-06-25/invoices"]["get"]["responses"]["200"],
                at: "GET /finances/invoices/2026-06-25/invoices 200"
            ),
            as: Amazon.`Selling Partner`.FinancesInvoices.GetInvoicesResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/finances/invoices/2026-06-25/invoices/{invoiceIdentifier}"]["get"]["responses"]["200"],
                at: "GET /finances/invoices/2026-06-25/invoices/{invoiceIdentifier} 200"
            ),
            as: Amazon.`Selling Partner`.FinancesInvoices.GetInvoiceResponse.self
        )
        #expect(count == 2)
    }
}
