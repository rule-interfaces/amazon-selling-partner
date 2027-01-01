import Amazon_Selling_Partner_Solicitations
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.Solicitations Tests` {}

extension `Amazon.Selling Partner.Solicitations Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("solicitations-api-model/solicitations")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/solicitations/v1/orders/{amazonOrderId}"]["get"]["responses"]["200"],
                at: "GET /solicitations/v1/orders/{amazonOrderId} 200"
            ),
            as: Amazon.`Selling Partner`.Solicitations.GetSolicitationActionsForOrderResponse.self
        )
        #expect(count == 2)
    }
}
