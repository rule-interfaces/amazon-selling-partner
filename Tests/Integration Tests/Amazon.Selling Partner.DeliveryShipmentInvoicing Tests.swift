import Amazon_Selling_Partner_Delivery_Shipment_Invoicing
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.DeliveryShipmentInvoicing Tests` {}

extension `Amazon.Selling Partner.DeliveryShipmentInvoicing Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("delivery-by-amazon/deliveryShipmentInvoiceV2022-07-01")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/delivery/2022-07-01/invoice/status"]["get"]["responses"]["200"],
                at: "GET /delivery/2022-07-01/invoice/status 200"
            ),
            as: Amazon.`Selling Partner`.DeliveryShipmentInvoicing.GetInvoiceStatusResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/delivery/2022-07-01/invoice"]["post"]["responses"]["200"],
                at: "POST /delivery/2022-07-01/invoice 200"
            ),
            as: AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Request.Submit.self
        )
        #expect(count == 2)
    }
}
