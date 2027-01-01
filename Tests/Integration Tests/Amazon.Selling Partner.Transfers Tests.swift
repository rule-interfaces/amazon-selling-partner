import Amazon_Selling_Partner_Transfers
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.Transfers Tests` {}

extension `Amazon.Selling Partner.Transfers Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("finances-api-model/transfers_2024-06-01")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/finances/transfers/2024-06-01/payouts/expected"]["get"]["responses"]["200"],
                at: "GET /finances/transfers/2024-06-01/payouts/expected 200"
            ),
            as: Amazon.`Selling Partner`.Transfers.ListExpectedPayoutsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/finances/transfers/2024-06-01/payouts"]["get"]["responses"]["200"],
                at: "GET /finances/transfers/2024-06-01/payouts 200"
            ),
            as: Amazon.`Selling Partner`.Transfers.ListPayoutsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/finances/transfers/2024-06-01/payouts"]["post"]["responses"]["200"],
                at: "POST /finances/transfers/2024-06-01/payouts 200"
            ),
            as: Amazon.`Selling Partner`.Transfers.InitiatePayoutResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/finances/transfers/2024-06-01/payouts"]["post"]["responses"]["200"],
                at: "POST /finances/transfers/2024-06-01/payouts 200"
            ),
            as: AmazonSellingPartnerTransfersContracts.API.Payouts.Request.Initiate.self
        )
        count += Example.holds(
            Example.replies(
                paths["/finances/transfers/2024-06-01/paymentMethods"]["get"]["responses"]["200"],
                at: "GET /finances/transfers/2024-06-01/paymentMethods 200"
            ),
            as: Amazon.`Selling Partner`.Transfers.GetPaymentMethodsResponse.self
        )
        #expect(count == 9)
    }
}
