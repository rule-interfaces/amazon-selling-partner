public import Amazon_Selling_Partner_Merchant_Fulfillment_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.MerchantFulfillment.Path {
    public struct Shipment: Sendable {
        package let contract: AmazonSellingPartnerMerchantFulfillmentContracts.API
        package let shipmentId: String
    }
}

extension Amazon.`Selling Partner`.MerchantFulfillment.Path {
    public func shipment(_ shipmentId: String) -> Amazon.`Selling Partner`.MerchantFulfillment.Path.Shipment { .init(contract: contract, shipmentId: shipmentId) }
}

extension Amazon.`Selling Partner`.MerchantFulfillment.Path.Shipment {
    public func get() async throws(Amazon.`Selling Partner`.MerchantFulfillment.Failure) -> Amazon.`Selling Partner`.MerchantFulfillment.GetShipmentResponse {
        try await self.contract.shipments.get(shipmentId: self.shipmentId).body
    }

    public func cancel() async throws(Amazon.`Selling Partner`.MerchantFulfillment.Failure) -> Amazon.`Selling Partner`.MerchantFulfillment.CancelShipmentResponse {
        try await self.contract.shipments.cancel(shipmentId: self.shipmentId).body
    }

    public func getReply() async throws(Amazon.`Selling Partner`.MerchantFulfillment.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Reply.GetHeaders, Amazon.`Selling Partner`.MerchantFulfillment.GetShipmentResponse>
    {
        try await self.contract.shipments.get(shipmentId: self.shipmentId)
    }

    public func cancelReply() async throws(Amazon.`Selling Partner`.MerchantFulfillment.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Reply.CancelHeaders, Amazon.`Selling Partner`.MerchantFulfillment.CancelShipmentResponse>
    {
        try await self.contract.shipments.cancel(shipmentId: self.shipmentId)
    }
}
