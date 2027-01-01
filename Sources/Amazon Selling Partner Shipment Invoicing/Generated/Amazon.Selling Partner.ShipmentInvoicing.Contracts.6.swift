public import Amazon_Selling_Partner_Shipment_Invoicing_Types

extension Amazon.`Selling Partner`.ShipmentInvoicing.Path {
    public struct Shipments: Sendable {
        package let contract: AmazonSellingPartnerShipmentInvoicingContracts.API
    }
}

extension Amazon.`Selling Partner`.ShipmentInvoicing.Path {
    public var shipments: Amazon.`Selling Partner`.ShipmentInvoicing.Path.Shipments { .init(contract: contract) }
}
