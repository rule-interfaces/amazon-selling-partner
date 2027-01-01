import Amazon_Selling_Partner_Fulfillment_Outbound_V2020
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.FulfillmentOutboundV2020 Tests` {}

extension `Amazon.Selling Partner.FulfillmentOutboundV2020 Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("fulfillment-outbound-api-model/fulfillmentOutbound_2020-07-01")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/fba/outbound/2020-07-01/fulfillmentOrders/preview"]["post"]["responses"]["200"],
                at: "POST /fba/outbound/2020-07-01/fulfillmentOrders/preview 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentOutboundV2020.GetFulfillmentPreviewResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/fba/outbound/2020-07-01/fulfillmentOrders/{sellerFulfillmentOrderId}/return"]["put"]["responses"]["200"],
                at: "PUT /fba/outbound/2020-07-01/fulfillmentOrders/{sellerFulfillmentOrderId}/return 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentOutboundV2020.CreateFulfillmentReturnResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/fba/outbound/2020-07-01/fulfillmentOrders"]["get"]["responses"]["200"],
                at: "GET /fba/outbound/2020-07-01/fulfillmentOrders 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentOutboundV2020.ListAllFulfillmentOrdersResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/fba/outbound/2020-07-01/fulfillmentOrders/{sellerFulfillmentOrderId}"]["get"]["responses"]["200"],
                at: "GET /fba/outbound/2020-07-01/fulfillmentOrders/{sellerFulfillmentOrderId} 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentOutboundV2020.GetFulfillmentOrderResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/fba/outbound/2020-07-01/deliveryOffers"]["post"]["responses"]["200"],
                at: "POST /fba/outbound/2020-07-01/deliveryOffers 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentOutboundV2020.GetDeliveryOffersResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/fba/outbound/2020-07-01/tracking"]["get"]["responses"]["200"],
                at: "GET /fba/outbound/2020-07-01/tracking 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentOutboundV2020.GetPackageTrackingDetailsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/fba/outbound/2020-07-01/returnReasonCodes"]["get"]["responses"]["200"],
                at: "GET /fba/outbound/2020-07-01/returnReasonCodes 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentOutboundV2020.ListReturnReasonCodesResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/fba/outbound/2020-07-01/features/inventory/{featureName}"]["get"]["responses"]["200"],
                at: "GET /fba/outbound/2020-07-01/features/inventory/{featureName} 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentOutboundV2020.GetFeatureInventoryResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/fba/outbound/2020-07-01/features/inventory/{featureName}/{sellerSku}"]["get"]["responses"]["200"],
                at: "GET /fba/outbound/2020-07-01/features/inventory/{featureName}/{sellerSku} 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentOutboundV2020.GetFeatureSkuResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/fba/outbound/2020-07-01/features"]["get"]["responses"]["200"],
                at: "GET /fba/outbound/2020-07-01/features 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentOutboundV2020.GetFeaturesResponse.self
        )
        #expect(count == 10)
    }
}
