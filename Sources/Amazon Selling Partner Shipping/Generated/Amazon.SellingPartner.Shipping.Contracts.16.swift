public import Amazon_Selling_Partner_Shipping_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Shipping.Path.Shipment {
    public struct Container: Sendable {
        package let contract: AmazonSellingPartnerShippingContracts.API
        package let shipmentId: String
        package let trackingId: String
    }
}

extension Amazon.SellingPartner.Shipping.Path.Shipment {
    public func container(_ trackingId: String) -> Amazon.SellingPartner.Shipping.Path.Shipment.Container { .init(contract: contract, shipmentId: shipmentId, trackingId: trackingId) }
}

extension Amazon.SellingPartner.Shipping.Path.Shipment.Container {
    public func label(
        labelSpecification: Amazon.SellingPartner.Shipping.LabelSpecification
    ) async throws(Amazon.SellingPartner.Shipping.Failure) -> Amazon.SellingPartner.Shipping.RetrieveShippingLabelResponse {
        try await self.contract.shipments.containers.label(
            shipmentId: self.shipmentId,
            trackingId: self.trackingId,
            AmazonSellingPartnerShippingContracts.API.Shipments.Containers.Request.Label(labelSpecification: labelSpecification)
        ).body
    }

    public func labelReply(
        labelSpecification: Amazon.SellingPartner.Shipping.LabelSpecification
    ) async throws(Amazon.SellingPartner.Shipping.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerShippingContracts.API.Shipments.Containers.Reply.LabelHeaders, Amazon.SellingPartner.Shipping.RetrieveShippingLabelResponse>
    {
        try await self.contract.shipments.containers.label(
            shipmentId: self.shipmentId,
            trackingId: self.trackingId,
            AmazonSellingPartnerShippingContracts.API.Shipments.Containers.Request.Label(labelSpecification: labelSpecification)
        )
    }
}
