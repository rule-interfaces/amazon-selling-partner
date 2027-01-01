import Amazon_Selling_Partner_Support
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.Support Tests` {}

extension `Amazon.Selling Partner.Support Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("support-api-model/support_2025-02-01")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/support/2025-02-01/cases/{caseId}/contacts"]["get"]["responses"]["200"],
                at: "GET /support/2025-02-01/cases/{caseId}/contacts 200"
            ),
            as: Amazon.`Selling Partner`.Support.ListContactsResult.self
        )
        count += Example.holds(
            Example.replies(
                paths["/support/2025-02-01/cases"]["post"]["responses"]["200"],
                at: "POST /support/2025-02-01/cases 200"
            ),
            as: Amazon.`Selling Partner`.Support.ListCasesResult.self
        )
        count += Example.holds(
            Example.requests(
                paths["/support/2025-02-01/cases"]["post"]["responses"]["200"],
                at: "POST /support/2025-02-01/cases 200"
            ),
            as: AmazonSellingPartnerSupportContracts.API.CasesValue.Request.List.self
        )
        count += Example.holds(
            Example.replies(
                paths["/support/2025-02-01/cases/{caseId}"]["get"]["responses"]["200"],
                at: "GET /support/2025-02-01/cases/{caseId} 200"
            ),
            as: Amazon.`Selling Partner`.Support.Case.self
        )
        #expect(count == 7)
    }
}
