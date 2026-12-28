public import Amazon_Selling_Partner_Fulfillment_Inbound_V0_Types

extension Amazon.SellingPartner.FulfillmentInboundV0.Path {
    public struct Shipment: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundV0Contracts.API
        package let shipmentId: String
    }
}

extension Amazon.SellingPartner.FulfillmentInboundV0.Path {
    public func shipment(_ shipmentId: String) -> Amazon.SellingPartner.FulfillmentInboundV0.Path.Shipment { .init(contract: contract, shipmentId: shipmentId) }
}
