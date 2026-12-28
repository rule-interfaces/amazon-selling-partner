public import Amazon_Selling_Partner_Shipment_Invoicing_Types

extension Amazon.SellingPartner.ShipmentInvoicing.Path {
    public struct Shipments: Sendable {
        package let contract: AmazonSellingPartnerShipmentInvoicingContracts.API
    }
}

extension Amazon.SellingPartner.ShipmentInvoicing.Path {
    public var shipments: Amazon.SellingPartner.ShipmentInvoicing.Path.Shipments { .init(contract: contract) }
}
