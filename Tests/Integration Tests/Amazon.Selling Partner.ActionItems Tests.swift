import Amazon_Selling_Partner_Action_Items
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.ActionItems Tests` {}

extension `Amazon.Selling Partner.ActionItems Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("action-items-api-model/actionItems_2026-06-01")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/actionItems/2026-06-01/items"]["get"]["responses"]["200"],
                at: "GET /actionItems/2026-06-01/items 200"
            ),
            as: Amazon.`Selling Partner`.ActionItems.ListActionItemsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/actionItems/2026-06-01/items/{actionItemId}"]["get"]["responses"]["200"],
                at: "GET /actionItems/2026-06-01/items/{actionItemId} 200"
            ),
            as: Amazon.`Selling Partner`.ActionItems.GetActionItemResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/actionItems/2026-06-01/items/{actionItemId}/dismissals"]["post"]["responses"]["200"],
                at: "POST /actionItems/2026-06-01/items/{actionItemId}/dismissals 200"
            ),
            as: Amazon.`Selling Partner`.ActionItems.DismissActionItemResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/actionItems/2026-06-01/items/{actionItemId}/dismissals"]["post"]["responses"]["200"],
                at: "POST /actionItems/2026-06-01/items/{actionItemId}/dismissals 200"
            ),
            as: AmazonSellingPartnerActionItemsContracts.API.Items.Request.Dismiss.self
        )
        #expect(count == 7)
    }
}
