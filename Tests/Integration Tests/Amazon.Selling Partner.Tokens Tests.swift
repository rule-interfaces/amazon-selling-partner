import Amazon_Selling_Partner_Tokens
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.Tokens Tests` {}

extension `Amazon.Selling Partner.Tokens Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("tokens-api-model/tokens_2021-03-01")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/tokens/2021-03-01/restrictedDataToken"]["post"]["responses"]["200"],
                at: "POST /tokens/2021-03-01/restrictedDataToken 200"
            ),
            as: Amazon.`Selling Partner`.Tokens.CreateRestrictedDataTokenResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/tokens/2021-03-01/restrictedDataToken"]["post"]["responses"]["200"],
                at: "POST /tokens/2021-03-01/restrictedDataToken 200"
            ),
            as: AmazonSellingPartnerTokensContracts.API.RestrictedDataToken.Request.Create.self
        )
        #expect(count == 4)
    }
}
