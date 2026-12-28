public import Amazon_Selling_Partner_Fulfillment_Inbound_V0_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.FulfillmentInboundV0.Path.Shipment {
    public struct BillOfLading: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundV0Contracts.API
        package let shipmentId: String
    }
}

extension Amazon.SellingPartner.FulfillmentInboundV0.Path.Shipment {
    public var billOfLading: Amazon.SellingPartner.FulfillmentInboundV0.Path.Shipment.BillOfLading { .init(contract: contract, shipmentId: shipmentId) }
}

extension Amazon.SellingPartner.FulfillmentInboundV0.Path.Shipment.BillOfLading {
    public func get() async throws(Amazon.SellingPartner.FulfillmentInboundV0.Failure) -> Amazon.SellingPartner.FulfillmentInboundV0.GetBillOfLadingResponse {
        try await self.contract.shipments.billOfLading.get(shipmentId: self.shipmentId).body
    }

    public func getReply() async throws(Amazon.SellingPartner.FulfillmentInboundV0.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.BillOfLading.Reply.GetHeaders, Amazon.SellingPartner.FulfillmentInboundV0.GetBillOfLadingResponse>
    {
        try await self.contract.shipments.billOfLading.get(shipmentId: self.shipmentId)
    }
}
