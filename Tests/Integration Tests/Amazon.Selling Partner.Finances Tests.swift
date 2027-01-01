import Amazon_Selling_Partner_Finances
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.Finances Tests` {}

extension `Amazon.Selling Partner.Finances Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("finances-api-model/finances_2024-06-19")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/finances/2024-06-19/transactions"]["get"]["responses"]["200"],
                at: "GET /finances/2024-06-19/transactions 200"
            ),
            as: Amazon.`Selling Partner`.Finances.ListTransactionsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/finances/2024-06-19/balances"]["get"]["responses"]["200"],
                at: "GET /finances/2024-06-19/balances 200"
            ),
            as: Amazon.`Selling Partner`.Finances.ListBalancesResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/finances/2024-06-19/summary"]["get"]["responses"]["200"],
                at: "GET /finances/2024-06-19/summary 200"
            ),
            as: Amazon.`Selling Partner`.Finances.SummaryResponse.self
        )
        #expect(count == 4)
    }
}
