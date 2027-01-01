public import Amazon_Selling_Partner_Shipment_Invoicing_Types

extension Amazon.`Selling Partner`.ShipmentInvoicing {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerShipmentInvoicingContracts.API

        public init(_ api: AmazonSellingPartnerShipmentInvoicingContracts.API) { contract = api }
    }
}
