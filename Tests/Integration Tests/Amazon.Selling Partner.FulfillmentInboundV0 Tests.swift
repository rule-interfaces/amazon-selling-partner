import Amazon_Selling_Partner_Fulfillment_Inbound_V0
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.FulfillmentInboundV0 Tests` {}

extension `Amazon.Selling Partner.FulfillmentInboundV0 Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("fulfillment-inbound-api-model/fulfillmentInboundV0")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/fba/inbound/v0/prepInstructions"]["get"]["responses"]["200"],
                at: "GET /fba/inbound/v0/prepInstructions 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInboundV0.GetPrepInstructionsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/fba/inbound/v0/shipments/{shipmentId}/labels"]["get"]["responses"]["200"],
                at: "GET /fba/inbound/v0/shipments/{shipmentId}/labels 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInboundV0.GetLabelsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/fba/inbound/v0/shipments/{shipmentId}/billOfLading"]["get"]["responses"]["200"],
                at: "GET /fba/inbound/v0/shipments/{shipmentId}/billOfLading 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInboundV0.GetBillOfLadingResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/fba/inbound/v0/shipments/{shipmentId}/items"]["get"]["responses"]["200"],
                at: "GET /fba/inbound/v0/shipments/{shipmentId}/items 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInboundV0.GetShipmentItemsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/fba/inbound/v0/shipments"]["get"]["responses"]["200"],
                at: "GET /fba/inbound/v0/shipments 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInboundV0.GetShipmentsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/fba/inbound/v0/shipmentItems"]["get"]["responses"]["200"],
                at: "GET /fba/inbound/v0/shipmentItems 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInboundV0.GetShipmentItemsResponse.self
        )
        #expect(count == 7)
    }
}
