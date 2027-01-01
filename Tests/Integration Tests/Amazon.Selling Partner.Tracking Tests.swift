import Amazon_Selling_Partner_Tracking
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.Tracking Tests` {}

extension `Amazon.Selling Partner.Tracking Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("tracking-api-model/tracking_2026-01-30")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/tracking/2026-01-30/shipments/track"]["get"]["responses"]["200"],
                at: "GET /tracking/2026-01-30/shipments/track 200"
            ),
            as: Amazon.`Selling Partner`.Tracking.GetShipmentTrackingResponse.self
        )
        #expect(count == 12)
    }
}
