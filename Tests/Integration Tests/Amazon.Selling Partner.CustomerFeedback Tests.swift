import Amazon_Selling_Partner_Customer_Feedback
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.CustomerFeedback Tests` {}

extension `Amazon.Selling Partner.CustomerFeedback Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("customer-feedback-api-model/customerFeedback_2024-06-01")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/customerFeedback/2024-06-01/items/{asin}/reviews/topics"]["get"]["responses"]["200"],
                at: "GET /customerFeedback/2024-06-01/items/{asin}/reviews/topics 200"
            ),
            as: Amazon.`Selling Partner`.CustomerFeedback.ItemReviewTopicsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/customerFeedback/2024-06-01/items/{asin}/reviews/trends"]["get"]["responses"]["200"],
                at: "GET /customerFeedback/2024-06-01/items/{asin}/reviews/trends 200"
            ),
            as: Amazon.`Selling Partner`.CustomerFeedback.ItemReviewTrendsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/customerFeedback/2024-06-01/items/{asin}/browseNode"]["get"]["responses"]["200"],
                at: "GET /customerFeedback/2024-06-01/items/{asin}/browseNode 200"
            ),
            as: Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/customerFeedback/2024-06-01/browseNodes/{browseNodeId}/reviews/topics"]["get"]["responses"]["200"],
                at: "GET /customerFeedback/2024-06-01/browseNodes/{browseNodeId}/reviews/topics 200"
            ),
            as: Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeReviewTopicsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/customerFeedback/2024-06-01/browseNodes/{browseNodeId}/reviews/trends"]["get"]["responses"]["200"],
                at: "GET /customerFeedback/2024-06-01/browseNodes/{browseNodeId}/reviews/trends 200"
            ),
            as: Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeReviewTrendsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/customerFeedback/2024-06-01/browseNodes/{browseNodeId}/returns/topics"]["get"]["responses"]["200"],
                at: "GET /customerFeedback/2024-06-01/browseNodes/{browseNodeId}/returns/topics 200"
            ),
            as: Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeReturnTopicsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/customerFeedback/2024-06-01/browseNodes/{browseNodeId}/returns/trends"]["get"]["responses"]["200"],
                at: "GET /customerFeedback/2024-06-01/browseNodes/{browseNodeId}/returns/trends 200"
            ),
            as: Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeReturnTrendsResponse.self
        )
        #expect(count == 14)
    }
}
