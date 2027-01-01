import Amazon_Selling_Partner_Fulfillment_Inbound
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.FulfillmentInbound Tests` {}

extension `Amazon.Selling Partner.FulfillmentInbound Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("fulfillment-inbound-api-model/fulfillmentInbound_2024-03-20")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/boxes"]["get"]["responses"]["200"],
                at: "GET /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/boxes 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.ListInboundPlanBoxesResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/cancellation"]["put"]["responses"]["202"],
                at: "PUT /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/cancellation 202"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.CancelInboundPlanResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/items"]["get"]["responses"]["200"],
                at: "GET /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/items 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.ListInboundPlanItemsResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/name"]["put"]["responses"]["204"],
                at: "PUT /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/name 204"
            ),
            as: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Name.Request.Update.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/packingGroups/{packingGroupId}/boxes"]["get"]["responses"]["200"],
                at: "GET /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/packingGroups/{packingGroupId}/boxes 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.ListPackingGroupBoxesResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/packingGroups/{packingGroupId}/items"]["get"]["responses"]["200"],
                at: "GET /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/packingGroups/{packingGroupId}/items 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.ListPackingGroupItemsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/packingOptions"]["get"]["responses"]["200"],
                at: "GET /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/packingOptions 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.ListPackingOptionsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/packingOptions"]["post"]["responses"]["202"],
                at: "POST /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/packingOptions 202"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.GeneratePackingOptionsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/packingOptions/{packingOptionId}/confirmation"]["post"]["responses"]["202"],
                at: "POST /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/packingOptions/{packingOptionId}/confirmation 202"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.ConfirmPackingOptionResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/pallets"]["get"]["responses"]["200"],
                at: "GET /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/pallets 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.ListInboundPlanPalletsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/placementOptions"]["get"]["responses"]["200"],
                at: "GET /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/placementOptions 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.ListPlacementOptionsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/placementOptions"]["post"]["responses"]["202"],
                at: "POST /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/placementOptions 202"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.GeneratePlacementOptionsResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/placementOptions"]["post"]["responses"]["202"],
                at: "POST /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/placementOptions 202"
            ),
            as: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PlacementOptions.Request.Generate.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/placementOptions/{placementOptionId}/confirmation"]["post"]["responses"]["202"],
                at: "POST /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/placementOptions/{placementOptionId}/confirmation 202"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.ConfirmPlacementOptionResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/boxes"]["get"]["responses"]["200"],
                at: "GET /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/boxes 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.ListShipmentBoxesResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/contentUpdatePreviews"]["get"]["responses"]["200"],
                at: "GET /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/contentUpdatePreviews 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.ListShipmentContentUpdatePreviewsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/contentUpdatePreviews"]["post"]["responses"]["202"],
                at: "POST /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/contentUpdatePreviews 202"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.GenerateShipmentContentUpdatePreviewsResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/contentUpdatePreviews"]["post"]["responses"]["202"],
                at: "POST /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/contentUpdatePreviews 202"
            ),
            as: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.ContentUpdatePreviews.Request.Generate.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/contentUpdatePreviews/{contentUpdatePreviewId}"]["get"]["responses"]["200"],
                at: "GET /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/contentUpdatePreviews/{contentUpdatePreviewId} 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.ContentUpdatePreview.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/contentUpdatePreviews/{contentUpdatePreviewId}/confirmation"]["post"]["responses"]["202"],
                at: "POST /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/contentUpdatePreviews/{contentUpdatePreviewId}/confirmation 202"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.ConfirmShipmentContentUpdatePreviewResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/deliveryChallanDocument"]["get"]["responses"]["200"],
                at: "GET /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/deliveryChallanDocument 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.GetDeliveryChallanDocumentResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/deliveryWindowOptions"]["get"]["responses"]["200"],
                at: "GET /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/deliveryWindowOptions 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.ListDeliveryWindowOptionsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/deliveryWindowOptions"]["post"]["responses"]["202"],
                at: "POST /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/deliveryWindowOptions 202"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.GenerateDeliveryWindowOptionsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/deliveryWindowOptions/{deliveryWindowOptionId}/confirmation"]["post"]["responses"]["202"],
                at: "POST /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/deliveryWindowOptions/{deliveryWindowOptionId}/confirmation 202"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.ConfirmDeliveryWindowOptionsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/items"]["get"]["responses"]["200"],
                at: "GET /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/items 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.ListShipmentItemsResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/name"]["put"]["responses"]["204"],
                at: "PUT /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/name 204"
            ),
            as: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.Name.Request.Update.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/pallets"]["get"]["responses"]["200"],
                at: "GET /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/pallets 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.ListShipmentPalletsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/selfShipAppointmentCancellation"]["put"]["responses"]["202"],
                at: "PUT /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/selfShipAppointmentCancellation 202"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.CancelSelfShipAppointmentResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/selfShipAppointmentCancellation"]["put"]["responses"]["202"],
                at: "PUT /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/selfShipAppointmentCancellation 202"
            ),
            as: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentCancellation.RequestValues.CallAsFunction.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/selfShipAppointmentSlots"]["get"]["responses"]["200"],
                at: "GET /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/selfShipAppointmentSlots 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.GetSelfShipAppointmentSlotsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/selfShipAppointmentSlots"]["post"]["responses"]["201"],
                at: "POST /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/selfShipAppointmentSlots 201"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.GenerateSelfShipAppointmentSlotsResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/selfShipAppointmentSlots"]["post"]["responses"]["201"],
                at: "POST /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/selfShipAppointmentSlots 201"
            ),
            as: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentSlots.Request.Generate.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/selfShipAppointmentSlots/{slotId}/schedule"]["post"]["responses"]["200"],
                at: "POST /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/selfShipAppointmentSlots/{slotId}/schedule 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.ScheduleSelfShipAppointmentResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/selfShipAppointmentSlots/{slotId}/schedule"]["post"]["responses"]["200"],
                at: "POST /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/selfShipAppointmentSlots/{slotId}/schedule 200"
            ),
            as: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentSlots.Request.Schedule.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/sourceAddress"]["put"]["responses"]["202"],
                at: "PUT /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/sourceAddress 202"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.UpdateShipmentSourceAddressResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/sourceAddress"]["put"]["responses"]["202"],
                at: "PUT /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/sourceAddress 202"
            ),
            as: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SourceAddress.Request.Update.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/trackingDetails"]["put"]["responses"]["202"],
                at: "PUT /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/trackingDetails 202"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.UpdateShipmentTrackingDetailsResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/trackingDetails"]["put"]["responses"]["202"],
                at: "PUT /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}/trackingDetails 202"
            ),
            as: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.TrackingDetails.Request.Update.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId}"]["get"]["responses"]["200"],
                at: "GET /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/shipments/{shipmentId} 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.Shipment.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/transportationOptions/confirmation"]["post"]["responses"]["202"],
                at: "POST /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/transportationOptions/confirmation 202"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.ConfirmTransportationOptionsResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/transportationOptions/confirmation"]["post"]["responses"]["202"],
                at: "POST /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/transportationOptions/confirmation 202"
            ),
            as: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.TransportationOptions.Confirmation.RequestValues.CallAsFunction.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/transportationOptions"]["get"]["responses"]["200"],
                at: "GET /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/transportationOptions 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.ListTransportationOptionsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/transportationOptions"]["post"]["responses"]["202"],
                at: "POST /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/transportationOptions 202"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.GenerateTransportationOptionsResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/transportationOptions"]["post"]["responses"]["202"],
                at: "POST /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/transportationOptions 202"
            ),
            as: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.TransportationOptions.Request.Generate.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/inboundPlans"]["get"]["responses"]["200"],
                at: "GET /inbound/fba/2024-03-20/inboundPlans 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.ListInboundPlansResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/inboundPlans"]["post"]["responses"]["202"],
                at: "POST /inbound/fba/2024-03-20/inboundPlans 202"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.CreateInboundPlanResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/inbound/fba/2024-03-20/inboundPlans"]["post"]["responses"]["202"],
                at: "POST /inbound/fba/2024-03-20/inboundPlans 202"
            ),
            as: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Request.Create.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}"]["get"]["responses"]["200"],
                at: "GET /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId} 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.InboundPlan.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/packingInformation"]["post"]["responses"]["202"],
                at: "POST /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/packingInformation 202"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.SetPackingInformationResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/packingInformation"]["post"]["responses"]["202"],
                at: "POST /inbound/fba/2024-03-20/inboundPlans/{inboundPlanId}/packingInformation 202"
            ),
            as: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Request.SetPackingInformation.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/items/compliance"]["get"]["responses"]["200"],
                at: "GET /inbound/fba/2024-03-20/items/compliance 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.ListItemComplianceDetailsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/items/compliance"]["put"]["responses"]["202"],
                at: "PUT /inbound/fba/2024-03-20/items/compliance 202"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.UpdateItemComplianceDetailsResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/inbound/fba/2024-03-20/items/compliance"]["put"]["responses"]["202"],
                at: "PUT /inbound/fba/2024-03-20/items/compliance 202"
            ),
            as: AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance.Request.Update.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/items/labels"]["post"]["responses"]["200"],
                at: "POST /inbound/fba/2024-03-20/items/labels 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.CreateMarketplaceItemLabelsResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/inbound/fba/2024-03-20/items/labels"]["post"]["responses"]["200"],
                at: "POST /inbound/fba/2024-03-20/items/labels 200"
            ),
            as: AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Labels.Request.Create.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/items/prepDetails"]["get"]["responses"]["200"],
                at: "GET /inbound/fba/2024-03-20/items/prepDetails 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.ListPrepDetailsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/items/prepDetails"]["post"]["responses"]["202"],
                at: "POST /inbound/fba/2024-03-20/items/prepDetails 202"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.SetPrepDetailsResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/inbound/fba/2024-03-20/items/prepDetails"]["post"]["responses"]["202"],
                at: "POST /inbound/fba/2024-03-20/items/prepDetails 202"
            ),
            as: AmazonSellingPartnerFulfillmentInboundContracts.API.Items.PrepDetails.Request.Set.self
        )
        count += Example.holds(
            Example.replies(
                paths["/inbound/fba/2024-03-20/operations/{operationId}"]["get"]["responses"]["200"],
                at: "GET /inbound/fba/2024-03-20/operations/{operationId} 200"
            ),
            as: Amazon.`Selling Partner`.FulfillmentInbound.InboundOperationStatus.self
        )
        #expect(count == 67)
    }
}
