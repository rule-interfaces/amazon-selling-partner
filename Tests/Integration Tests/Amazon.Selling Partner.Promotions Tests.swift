import Amazon_Selling_Partner_Promotions
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.Promotions Tests` {}

extension `Amazon.Selling Partner.Promotions Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("promotions-api-model/promotions_2025-12-01")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/promotions/2025-12-01/promotions/{promotionId}/selections/{selectionId}"]["get"]["responses"]["200"],
                at: "GET /promotions/2025-12-01/promotions/{promotionId}/selections/{selectionId} 200"
            ),
            as: Amazon.`Selling Partner`.Promotions.GetSelectionResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/promotions/2025-12-01/promotions"]["get"]["responses"]["200"],
                at: "GET /promotions/2025-12-01/promotions 200"
            ),
            as: Amazon.`Selling Partner`.Promotions.SearchPromotionsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/promotions/2025-12-01/promotions/{promotionId}"]["get"]["responses"]["200"],
                at: "GET /promotions/2025-12-01/promotions/{promotionId} 200"
            ),
            as: Amazon.`Selling Partner`.Promotions.GetPromotionResponse.self
        )
        #expect(count == 9)
    }
}
