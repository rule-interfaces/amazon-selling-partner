import Amazon_Selling_Partner_Shipping
import JSON
import Testing

@Suite struct `Amazon.SellingPartner.Shipping Tests` {}

extension `Amazon.SellingPartner.Shipping Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("shipping-api-model/shipping")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/shipping/v1/shipments/{shipmentId}/containers/{trackingId}/label"]["post"]["responses"]["200"],
                at: "POST /shipping/v1/shipments/{shipmentId}/containers/{trackingId}/label 200"
            ),
            as: Amazon.SellingPartner.Shipping.RetrieveShippingLabelResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/shipping/v1/shipments"]["post"]["responses"]["200"],
                at: "POST /shipping/v1/shipments 200"
            ),
            as: Amazon.SellingPartner.Shipping.CreateShipmentResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/shipping/v1/shipments"]["post"]["responses"]["200"],
                at: "POST /shipping/v1/shipments 200"
            ),
            as: AmazonSellingPartnerShippingContracts.API.Shipments.Request.Create.self
        )
        count += Example.holds(
            Example.replies(
                paths["/shipping/v1/shipments/{shipmentId}"]["get"]["responses"]["200"],
                at: "GET /shipping/v1/shipments/{shipmentId} 200"
            ),
            as: Amazon.SellingPartner.Shipping.GetShipmentResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/shipping/v1/shipments/{shipmentId}/purchaseLabels"]["post"]["responses"]["200"],
                at: "POST /shipping/v1/shipments/{shipmentId}/purchaseLabels 200"
            ),
            as: Amazon.SellingPartner.Shipping.PurchaseLabelsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/shipping/v1/purchaseShipment"]["post"]["responses"]["200"],
                at: "POST /shipping/v1/purchaseShipment 200"
            ),
            as: Amazon.SellingPartner.Shipping.PurchaseShipmentResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/shipping/v1/purchaseShipment"]["post"]["responses"]["200"],
                at: "POST /shipping/v1/purchaseShipment 200"
            ),
            as: AmazonSellingPartnerShippingContracts.API.PurchaseShipment.RequestValues.CallAsFunction.self
        )
        count += Example.holds(
            Example.replies(
                paths["/shipping/v1/rates"]["post"]["responses"]["200"],
                at: "POST /shipping/v1/rates 200"
            ),
            as: Amazon.SellingPartner.Shipping.GetRatesResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/shipping/v1/account"]["get"]["responses"]["200"],
                at: "GET /shipping/v1/account 200"
            ),
            as: Amazon.SellingPartner.Shipping.GetAccountResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/shipping/v1/tracking/{trackingId}"]["get"]["responses"]["200"],
                at: "GET /shipping/v1/tracking/{trackingId} 200"
            ),
            as: Amazon.SellingPartner.Shipping.GetTrackingInformationResponse.self
        )
        #expect(count == 17)
    }
}
