import Amazon_Selling_Partner_Vendor_Shipments
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.VendorShipments Tests` {}

extension `Amazon.Selling Partner.VendorShipments Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("vendor-shipments-api-model/vendorShipments")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/vendor/shipping/v1/shipmentConfirmations"]["post"]["responses"]["202"],
                at: "POST /vendor/shipping/v1/shipmentConfirmations 202"
            ),
            as: Amazon.`Selling Partner`.VendorShipments.SubmitShipmentConfirmationsResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/vendor/shipping/v1/shipmentConfirmations"]["post"]["responses"]["202"],
                at: "POST /vendor/shipping/v1/shipmentConfirmations 202"
            ),
            as: AmazonSellingPartnerVendorShipmentsContracts.API.ShipmentConfirmations.Request.Submit.self
        )
        count += Example.holds(
            Example.replies(
                paths["/vendor/shipping/v1/shipments"]["get"]["responses"]["200"],
                at: "GET /vendor/shipping/v1/shipments 200"
            ),
            as: Amazon.`Selling Partner`.VendorShipments.GetShipmentDetailsResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/vendor/shipping/v1/shipments"]["post"]["responses"]["202"],
                at: "POST /vendor/shipping/v1/shipments 202"
            ),
            as: Amazon.`Selling Partner`.VendorShipments.SubmitShipmentConfirmationsResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/vendor/shipping/v1/shipments"]["post"]["responses"]["202"],
                at: "POST /vendor/shipping/v1/shipments 202"
            ),
            as: AmazonSellingPartnerVendorShipmentsContracts.API.Shipments.Request.Submit.self
        )
        count += Example.holds(
            Example.replies(
                paths["/vendor/shipping/v1/transportLabels"]["get"]["responses"]["200"],
                at: "GET /vendor/shipping/v1/transportLabels 200"
            ),
            as: Amazon.`Selling Partner`.VendorShipments.GetShipmentLabels.self
        )
        #expect(count == 13)
    }
}
