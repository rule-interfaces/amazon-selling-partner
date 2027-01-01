import Amazon_Selling_Partner_Finances_V0
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.FinancesV0 Tests` {}

extension `Amazon.Selling Partner.FinancesV0 Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("finances-api-model/financesV0")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/finances/v0/financialEventGroups/{eventGroupId}/financialEvents"]["get"]["responses"]["200"],
                at: "GET /finances/v0/financialEventGroups/{eventGroupId}/financialEvents 200"
            ),
            as: Amazon.`Selling Partner`.FinancesV0.ListFinancialEventsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/finances/v0/financialEventGroups"]["get"]["responses"]["200"],
                at: "GET /finances/v0/financialEventGroups 200"
            ),
            as: Amazon.`Selling Partner`.FinancesV0.ListFinancialEventGroupsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/finances/v0/orders/{orderId}/financialEvents"]["get"]["responses"]["200"],
                at: "GET /finances/v0/orders/{orderId}/financialEvents 200"
            ),
            as: Amazon.`Selling Partner`.FinancesV0.ListFinancialEventsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/finances/v0/financialEvents"]["get"]["responses"]["200"],
                at: "GET /finances/v0/financialEvents 200"
            ),
            as: Amazon.`Selling Partner`.FinancesV0.ListFinancialEventsResponse.self
        )
        #expect(count == 4)
    }
}
