import Amazon_Selling_Partner_Finance_Remittance
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.FinanceRemittance Tests` {}

extension `Amazon.Selling Partner.FinanceRemittance Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("finance-remittance-api-model/financeRemittance-2026-03-17")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/finances/remittances/2026-03-17/remittances"]["get"]["responses"]["200"],
                at: "GET /finances/remittances/2026-03-17/remittances 200"
            ),
            as: Amazon.`Selling Partner`.FinanceRemittance.GetRemittancesResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/finances/remittances/2026-03-17/remittances/{uniquePaymentId}"]["get"]["responses"]["200"],
                at: "GET /finances/remittances/2026-03-17/remittances/{uniquePaymentId} 200"
            ),
            as: Amazon.`Selling Partner`.FinanceRemittance.GetRemittanceResponse.self
        )
        #expect(count == 4)
    }
}
