import Amazon_Selling_Partner_FBA_Inbound_Eligibility
import JSON
import Testing

@Suite struct `Amazon.SellingPartner.FBAInboundEligibility Tests` {}

extension `Amazon.SellingPartner.FBAInboundEligibility Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("fba-inbound-eligibility-api-model/fbaInbound")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/fba/inbound/v1/eligibility/itemPreview"]["get"]["responses"]["200"],
                at: "GET /fba/inbound/v1/eligibility/itemPreview 200"
            ),
            as: Amazon.SellingPartner.FBAInboundEligibility.GetItemEligibilityPreviewResponse.self
        )
        #expect(count == 2)
    }
}
