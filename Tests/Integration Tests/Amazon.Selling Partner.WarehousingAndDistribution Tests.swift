import Amazon_Selling_Partner_Warehousing_and_Distribution
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.WarehousingAndDistribution Tests` {}

extension `Amazon.Selling Partner.WarehousingAndDistribution Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("amazon-warehousing-and-distribution-model/awd_2024-05-09")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/awd/2024-05-09/inboundOrders"]["post"]["responses"]["201"],
                at: "POST /awd/2024-05-09/inboundOrders 201"
            ),
            as: Amazon.`Selling Partner`.WarehousingAndDistribution.InboundOrderReference.self
        )
        count += Example.holds(
            Example.requests(
                paths["/awd/2024-05-09/inboundOrders"]["post"]["responses"]["201"],
                at: "POST /awd/2024-05-09/inboundOrders 201"
            ),
            as: AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundOrders.Request.Create.self
        )
        count += Example.holds(
            Example.replies(
                paths["/awd/2024-05-09/inboundOrders/{orderId}"]["get"]["responses"]["200"],
                at: "GET /awd/2024-05-09/inboundOrders/{orderId} 200"
            ),
            as: Amazon.`Selling Partner`.WarehousingAndDistribution.InboundOrder.self
        )
        count += Example.holds(
            Example.requests(
                paths["/awd/2024-05-09/inboundOrders/{orderId}"]["put"]["responses"]["204"],
                at: "PUT /awd/2024-05-09/inboundOrders/{orderId} 204"
            ),
            as: AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundOrders.Request.Update.self
        )
        count += Example.holds(
            Example.replies(
                paths["/awd/2024-05-09/inboundShipments/{shipmentId}/labels"]["get"]["responses"]["200"],
                at: "GET /awd/2024-05-09/inboundShipments/{shipmentId}/labels 200"
            ),
            as: Amazon.`Selling Partner`.WarehousingAndDistribution.ShipmentLabels.self
        )
        count += Example.holds(
            Example.replies(
                paths["/awd/2024-05-09/inboundShipments/{shipmentId}/labelPageTypes"]["get"]["responses"]["200"],
                at: "GET /awd/2024-05-09/inboundShipments/{shipmentId}/labelPageTypes 200"
            ),
            as: Amazon.`Selling Partner`.WarehousingAndDistribution.ShipmentLabelPageTypes.self
        )
        count += Example.holds(
            Example.requests(
                paths["/awd/2024-05-09/inboundShipments/{shipmentId}/transport"]["put"]["responses"]["204"],
                at: "PUT /awd/2024-05-09/inboundShipments/{shipmentId}/transport 204"
            ),
            as: AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Transport.Request.Update.self
        )
        count += Example.holds(
            Example.replies(
                paths["/awd/2024-05-09/inboundShipments/{shipmentId}"]["get"]["responses"]["200"],
                at: "GET /awd/2024-05-09/inboundShipments/{shipmentId} 200"
            ),
            as: Amazon.`Selling Partner`.WarehousingAndDistribution.InboundShipment.self
        )
        count += Example.holds(
            Example.replies(
                paths["/awd/2024-05-09/inboundShipments"]["get"]["responses"]["200"],
                at: "GET /awd/2024-05-09/inboundShipments 200"
            ),
            as: Amazon.`Selling Partner`.WarehousingAndDistribution.ShipmentListing.self
        )
        count += Example.holds(
            Example.replies(
                paths["/awd/2024-05-09/inboundEligibility"]["post"]["responses"]["200"],
                at: "POST /awd/2024-05-09/inboundEligibility 200"
            ),
            as: Amazon.`Selling Partner`.WarehousingAndDistribution.InboundEligibility.self
        )
        count += Example.holds(
            Example.requests(
                paths["/awd/2024-05-09/inboundEligibility"]["post"]["responses"]["200"],
                at: "POST /awd/2024-05-09/inboundEligibility 200"
            ),
            as: AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundEligibility.Request.Check.self
        )
        count += Example.holds(
            Example.replies(
                paths["/awd/2024-05-09/inventory"]["get"]["responses"]["200"],
                at: "GET /awd/2024-05-09/inventory 200"
            ),
            as: Amazon.`Selling Partner`.WarehousingAndDistribution.InventoryListing.self
        )
        count += Example.holds(
            Example.replies(
                paths["/awd/2024-05-09/outboundOrders"]["get"]["responses"]["200"],
                at: "GET /awd/2024-05-09/outboundOrders 200"
            ),
            as: Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundListing.self
        )
        count += Example.holds(
            Example.replies(
                paths["/awd/2024-05-09/outboundOrders"]["post"]["responses"]["201"],
                at: "POST /awd/2024-05-09/outboundOrders 201"
            ),
            as: Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundOrderReference.self
        )
        count += Example.holds(
            Example.requests(
                paths["/awd/2024-05-09/outboundOrders"]["post"]["responses"]["201"],
                at: "POST /awd/2024-05-09/outboundOrders 201"
            ),
            as: AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Request.Create.self
        )
        count += Example.holds(
            Example.replies(
                paths["/awd/2024-05-09/outboundOrders/{orderId}"]["get"]["responses"]["200"],
                at: "GET /awd/2024-05-09/outboundOrders/{orderId} 200"
            ),
            as: Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundOrder.self
        )
        count += Example.holds(
            Example.replies(
                paths["/awd/2024-05-09/outboundOrders/{orderId}"]["put"]["responses"]["200"],
                at: "PUT /awd/2024-05-09/outboundOrders/{orderId} 200"
            ),
            as: Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundOrderReference.self
        )
        count += Example.holds(
            Example.requests(
                paths["/awd/2024-05-09/outboundOrders/{orderId}"]["put"]["responses"]["200"],
                at: "PUT /awd/2024-05-09/outboundOrders/{orderId} 200"
            ),
            as: AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Request.Update.self
        )
        count += Example.holds(
            Example.replies(
                paths["/awd/2024-05-09/replenishmentOrders"]["get"]["responses"]["200"],
                at: "GET /awd/2024-05-09/replenishmentOrders 200"
            ),
            as: Amazon.`Selling Partner`.WarehousingAndDistribution.ReplenishmentOrderListing.self
        )
        count += Example.holds(
            Example.replies(
                paths["/awd/2024-05-09/replenishmentOrders"]["post"]["responses"]["201"],
                at: "POST /awd/2024-05-09/replenishmentOrders 201"
            ),
            as: Amazon.`Selling Partner`.WarehousingAndDistribution.ReplenishmentOrderReference.self
        )
        count += Example.holds(
            Example.requests(
                paths["/awd/2024-05-09/replenishmentOrders"]["post"]["responses"]["201"],
                at: "POST /awd/2024-05-09/replenishmentOrders 201"
            ),
            as: AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Request.Create.self
        )
        count += Example.holds(
            Example.replies(
                paths["/awd/2024-05-09/replenishmentOrders/{orderId}"]["get"]["responses"]["200"],
                at: "GET /awd/2024-05-09/replenishmentOrders/{orderId} 200"
            ),
            as: Amazon.`Selling Partner`.WarehousingAndDistribution.ReplenishmentOrder.self
        )
        #expect(count == 22)
    }
}
