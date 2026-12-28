public import Amazon_Selling_Partner_Shipping_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Shipping.Path {
    public struct Shipment: Sendable {
        package let contract: AmazonSellingPartnerShippingContracts.API
        package let shipmentId: String
    }
}

extension Amazon.SellingPartner.Shipping.Path {
    public func shipment(_ shipmentId: String) -> Amazon.SellingPartner.Shipping.Path.Shipment { .init(contract: contract, shipmentId: shipmentId) }
}

extension Amazon.SellingPartner.Shipping.Path.Shipment {
    public func get() async throws(Amazon.SellingPartner.Shipping.Failure) -> Amazon.SellingPartner.Shipping.GetShipmentResponse {
        try await self.contract.shipments.get(shipmentId: self.shipmentId).body
    }

    public func cancel() async throws(Amazon.SellingPartner.Shipping.Failure) -> Amazon.SellingPartner.Shipping.CancelShipmentResponse {
        try await self.contract.shipments.cancel(shipmentId: self.shipmentId).body
    }

    public func purchaseLabels(
        rateId: String,
        labelSpecification: Amazon.SellingPartner.Shipping.LabelSpecification
    ) async throws(Amazon.SellingPartner.Shipping.Failure) -> Amazon.SellingPartner.Shipping.PurchaseLabelsResponse {
        try await self.contract.shipments.purchaseLabels(
            shipmentId: self.shipmentId,
            AmazonSellingPartnerShippingContracts.API.Shipments.Request.PurchaseLabels(rateId: rateId, labelSpecification: labelSpecification)
        ).body
    }

    public func getReply() async throws(Amazon.SellingPartner.Shipping.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerShippingContracts.API.Shipments.Reply.GetHeaders, Amazon.SellingPartner.Shipping.GetShipmentResponse>
    {
        try await self.contract.shipments.get(shipmentId: self.shipmentId)
    }

    public func cancelReply() async throws(Amazon.SellingPartner.Shipping.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerShippingContracts.API.Shipments.Reply.CancelHeaders, Amazon.SellingPartner.Shipping.CancelShipmentResponse>
    {
        try await self.contract.shipments.cancel(shipmentId: self.shipmentId)
    }

    public func purchaseLabelsReply(
        rateId: String,
        labelSpecification: Amazon.SellingPartner.Shipping.LabelSpecification
    ) async throws(Amazon.SellingPartner.Shipping.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerShippingContracts.API.Shipments.Reply.PurchaseLabelsHeaders, Amazon.SellingPartner.Shipping.PurchaseLabelsResponse>
    {
        try await self.contract.shipments.purchaseLabels(
            shipmentId: self.shipmentId,
            AmazonSellingPartnerShippingContracts.API.Shipments.Request.PurchaseLabels(rateId: rateId, labelSpecification: labelSpecification)
        )
    }
}
