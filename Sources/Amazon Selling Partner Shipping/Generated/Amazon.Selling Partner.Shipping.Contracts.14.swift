public import Amazon_Selling_Partner_Shipping_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Shipping.Path {
    public struct Shipment: Sendable {
        package let contract: AmazonSellingPartnerShippingContracts.API
        package let shipmentId: String
    }
}

extension Amazon.`Selling Partner`.Shipping.Path {
    public func shipment(_ shipmentId: String) -> Amazon.`Selling Partner`.Shipping.Path.Shipment { .init(contract: contract, shipmentId: shipmentId) }
}

extension Amazon.`Selling Partner`.Shipping.Path.Shipment {
    public func get() async throws(Amazon.`Selling Partner`.Shipping.Failure) -> Amazon.`Selling Partner`.Shipping.GetShipmentResponse {
        try await self.contract.shipments.get(shipmentId: self.shipmentId).body
    }

    public func cancel() async throws(Amazon.`Selling Partner`.Shipping.Failure) -> Amazon.`Selling Partner`.Shipping.CancelShipmentResponse {
        try await self.contract.shipments.cancel(shipmentId: self.shipmentId).body
    }

    public func purchaseLabels(
        rateId: String,
        labelSpecification: Amazon.`Selling Partner`.Shipping.LabelSpecification
    ) async throws(Amazon.`Selling Partner`.Shipping.Failure) -> Amazon.`Selling Partner`.Shipping.PurchaseLabelsResponse {
        try await self.contract.shipments.purchaseLabels(
            shipmentId: self.shipmentId,
            AmazonSellingPartnerShippingContracts.API.Shipments.Request.PurchaseLabels(rateId: rateId, labelSpecification: labelSpecification)
        ).body
    }

    public func getReply() async throws(Amazon.`Selling Partner`.Shipping.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerShippingContracts.API.Shipments.Reply.GetHeaders, Amazon.`Selling Partner`.Shipping.GetShipmentResponse>
    {
        try await self.contract.shipments.get(shipmentId: self.shipmentId)
    }

    public func cancelReply() async throws(Amazon.`Selling Partner`.Shipping.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerShippingContracts.API.Shipments.Reply.CancelHeaders, Amazon.`Selling Partner`.Shipping.CancelShipmentResponse>
    {
        try await self.contract.shipments.cancel(shipmentId: self.shipmentId)
    }

    public func purchaseLabelsReply(
        rateId: String,
        labelSpecification: Amazon.`Selling Partner`.Shipping.LabelSpecification
    ) async throws(Amazon.`Selling Partner`.Shipping.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerShippingContracts.API.Shipments.Reply.PurchaseLabelsHeaders, Amazon.`Selling Partner`.Shipping.PurchaseLabelsResponse>
    {
        try await self.contract.shipments.purchaseLabels(
            shipmentId: self.shipmentId,
            AmazonSellingPartnerShippingContracts.API.Shipments.Request.PurchaseLabels(rateId: rateId, labelSpecification: labelSpecification)
        )
    }
}
