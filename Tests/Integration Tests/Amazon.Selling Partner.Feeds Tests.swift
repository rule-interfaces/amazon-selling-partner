import Amazon_Selling_Partner_Feeds
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.Feeds Tests` {}

extension `Amazon.Selling Partner.Feeds Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("feeds-api-model/feeds_2021-06-30")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/feeds/2021-06-30/feeds"]["get"]["responses"]["200"],
                at: "GET /feeds/2021-06-30/feeds 200"
            ),
            as: Amazon.`Selling Partner`.Feeds.GetFeedsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/feeds/2021-06-30/feeds"]["post"]["responses"]["202"],
                at: "POST /feeds/2021-06-30/feeds 202"
            ),
            as: Amazon.`Selling Partner`.Feeds.CreateFeedResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/feeds/2021-06-30/feeds"]["post"]["responses"]["202"],
                at: "POST /feeds/2021-06-30/feeds 202"
            ),
            as: AmazonSellingPartnerFeedsContracts.API.Feeds.Request.Create.self
        )
        count += Example.holds(
            Example.replies(
                paths["/feeds/2021-06-30/feeds/{feedId}"]["get"]["responses"]["200"],
                at: "GET /feeds/2021-06-30/feeds/{feedId} 200"
            ),
            as: Amazon.`Selling Partner`.Feeds.Feed.self
        )
        count += Example.holds(
            Example.replies(
                paths["/feeds/2021-06-30/documents"]["post"]["responses"]["201"],
                at: "POST /feeds/2021-06-30/documents 201"
            ),
            as: Amazon.`Selling Partner`.Feeds.CreateFeedDocumentResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/feeds/2021-06-30/documents"]["post"]["responses"]["201"],
                at: "POST /feeds/2021-06-30/documents 201"
            ),
            as: AmazonSellingPartnerFeedsContracts.API.Documents.Request.Create.self
        )
        count += Example.holds(
            Example.replies(
                paths["/feeds/2021-06-30/documents/{feedDocumentId}"]["get"]["responses"]["200"],
                at: "GET /feeds/2021-06-30/documents/{feedDocumentId} 200"
            ),
            as: Amazon.`Selling Partner`.Feeds.FeedDocument.self
        )
        #expect(count == 18)
    }
}
