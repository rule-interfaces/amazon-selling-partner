import Amazon_Selling_Partner_Shipment_Invoicing
import JSON
import Testing

@Suite struct `Amazon.SellingPartner.ShipmentInvoicing Tests` {}

extension `Amazon.SellingPartner.ShipmentInvoicing Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("shipment-invoicing-api-model/shipmentInvoicingV0")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/fba/outbound/brazil/v0/shipments/{shipmentId}/invoice/status"]["get"]["responses"]["200"],
                at: "GET /fba/outbound/brazil/v0/shipments/{shipmentId}/invoice/status 200"
            ),
            as: Amazon.SellingPartner.ShipmentInvoicing.GetInvoiceStatusResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/fba/outbound/brazil/v0/shipments/{shipmentId}/invoice"]["post"]["responses"]["200"],
                at: "POST /fba/outbound/brazil/v0/shipments/{shipmentId}/invoice 200"
            ),
            as: AmazonSellingPartnerShipmentInvoicingContracts.API.Shipments.Invoice.Request.Submit.self
        )
        count += Example.holds(
            Example.replies(
                paths["/fba/outbound/brazil/v0/shipments/{shipmentId}"]["get"]["responses"]["200"],
                at: "GET /fba/outbound/brazil/v0/shipments/{shipmentId} 200"
            ),
            as: Amazon.SellingPartner.ShipmentInvoicing.GetShipmentDetailsResponse.self
        )
        #expect(count == 3)
    }
}
