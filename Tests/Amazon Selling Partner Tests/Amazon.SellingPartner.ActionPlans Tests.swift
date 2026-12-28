import Amazon_Selling_Partner_Action_Plans
import JSON
import Testing

@Suite struct `Amazon.SellingPartner.ActionPlans Tests` {}

extension `Amazon.SellingPartner.ActionPlans Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("action-plans-api-model/actionPlans_2026-06-01")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/actionPlans/2026-06-01/plans/{actionPlanId}"]["get"]["responses"]["200"],
                at: "GET /actionPlans/2026-06-01/plans/{actionPlanId} 200"
            ),
            as: Amazon.SellingPartner.ActionPlans.GetActionPlanResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/actionPlans/2026-06-01/plans"]["get"]["responses"]["200"],
                at: "GET /actionPlans/2026-06-01/plans 200"
            ),
            as: Amazon.SellingPartner.ActionPlans.ListActionPlansResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/actionPlans/2026-06-01/plans"]["post"]["responses"]["200"],
                at: "POST /actionPlans/2026-06-01/plans 200"
            ),
            as: Amazon.SellingPartner.ActionPlans.GetActionPlanResponse.self
        )
        #expect(count == 6)
    }
}
