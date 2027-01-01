public import Amazon_Selling_Partner_Shipping_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Shipping.Path.Shipment {
    public struct Container: Sendable {
        package let contract: AmazonSellingPartnerShippingContracts.API
        package let shipmentId: String
        package let trackingId: String
    }
}

extension Amazon.`Selling Partner`.Shipping.Path.Shipment {
    public func container(_ trackingId: String) -> Amazon.`Selling Partner`.Shipping.Path.Shipment.Container { .init(contract: contract, shipmentId: shipmentId, trackingId: trackingId) }
}

extension Amazon.`Selling Partner`.Shipping.Path.Shipment.Container {
    public func label(
        labelSpecification: Amazon.`Selling Partner`.Shipping.LabelSpecification
    ) async throws(Amazon.`Selling Partner`.Shipping.Failure) -> Amazon.`Selling Partner`.Shipping.RetrieveShippingLabelResponse {
        try await self.contract.shipments.containers.label(
            shipmentId: self.shipmentId,
            trackingId: self.trackingId,
            AmazonSellingPartnerShippingContracts.API.Shipments.Containers.Request.Label(labelSpecification: labelSpecification)
        ).body
    }

    public func labelReply(
        labelSpecification: Amazon.`Selling Partner`.Shipping.LabelSpecification
    ) async throws(Amazon.`Selling Partner`.Shipping.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerShippingContracts.API.Shipments.Containers.Reply.LabelHeaders, Amazon.`Selling Partner`.Shipping.RetrieveShippingLabelResponse>
    {
        try await self.contract.shipments.containers.label(
            shipmentId: self.shipmentId,
            trackingId: self.trackingId,
            AmazonSellingPartnerShippingContracts.API.Shipments.Containers.Request.Label(labelSpecification: labelSpecification)
        )
    }
}
