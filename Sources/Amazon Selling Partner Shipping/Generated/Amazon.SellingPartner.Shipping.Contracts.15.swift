public import Amazon_Selling_Partner_Shipping_Types

extension Amazon.SellingPartner.Shipping.Path.Shipment {
    public struct Containers: Sendable {
        package let contract: AmazonSellingPartnerShippingContracts.API
        package let shipmentId: String
    }
}

extension Amazon.SellingPartner.Shipping.Path.Shipment {
    public var containers: Amazon.SellingPartner.Shipping.Path.Shipment.Containers { .init(contract: contract, shipmentId: shipmentId) }
}
