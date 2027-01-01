import Amazon_Selling_Partner_A_Plus_Content
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.APlusContent Tests` {}

extension `Amazon.Selling Partner.APlusContent Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("aplus-content-api-model/aplusContent_2020-11-01")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/aplus/2020-11-01/media"]["post"]["responses"]["200"],
                at: "POST /aplus/2020-11-01/media 200"
            ),
            as: Amazon.`Selling Partner`.APlusContent.CreateMediaResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/aplus/2020-11-01/media"]["post"]["responses"]["201"],
                at: "POST /aplus/2020-11-01/media 201"
            ),
            as: Amazon.`Selling Partner`.APlusContent.CreateMediaResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/aplus/2020-11-01/media"]["post"]["responses"]["200"],
                at: "POST /aplus/2020-11-01/media 200"
            ),
            as: AmazonSellingPartnerAPlusContentContracts.API.Media.Request.Create.self
        )
        count += Example.holds(
            Example.requests(
                paths["/aplus/2020-11-01/media"]["post"]["responses"]["201"],
                at: "POST /aplus/2020-11-01/media 201"
            ),
            as: AmazonSellingPartnerAPlusContentContracts.API.Media.Request.Create.self
        )
        count += Example.holds(
            Example.replies(
                paths["/aplus/2020-11-01/media/{mediaId}"]["get"]["responses"]["200"],
                at: "GET /aplus/2020-11-01/media/{mediaId} 200"
            ),
            as: Amazon.`Selling Partner`.APlusContent.GetMediaResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/aplus/2020-11-01/media/{mediaId}"]["patch"]["responses"]["200"],
                at: "PATCH /aplus/2020-11-01/media/{mediaId} 200"
            ),
            as: Amazon.`Selling Partner`.APlusContent.UpdateMediaResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/aplus/2020-11-01/media/{mediaId}"]["patch"]["responses"]["200"],
                at: "PATCH /aplus/2020-11-01/media/{mediaId} 200"
            ),
            as: AmazonSellingPartnerAPlusContentContracts.API.Media.Request.Update.self
        )
        #expect(count == 19)
    }
}
