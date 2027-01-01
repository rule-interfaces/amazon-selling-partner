public import Amazon_Selling_Partner_Fulfillment_Outbound_V2020_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.Path.FulfillmentOrder {
    public struct Status: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API
        package let sellerFulfillmentOrderId: String
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.Path.FulfillmentOrder {
    public var status: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Path.FulfillmentOrder.Status { .init(contract: contract, sellerFulfillmentOrderId: sellerFulfillmentOrderId) }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.Path.FulfillmentOrder.Status {
    public func submit(
        fulfillmentOrderStatus: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Status.Request.Submit.FulfillmentOrderStatus? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure) -> Amazon.`Selling Partner`.FulfillmentOutboundV2020.SubmitFulfillmentOrderStatusUpdateResponse {
        try await self.contract.fulfillmentOrders.status.submit(
            sellerFulfillmentOrderId: self.sellerFulfillmentOrderId,
            AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Status.Request.Submit(fulfillmentOrderStatus: fulfillmentOrderStatus)
        ).body
    }

    public func submitReply(
        fulfillmentOrderStatus: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Status.Request.Submit.FulfillmentOrderStatus? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Status.Reply.SubmitHeaders,
            Amazon.`Selling Partner`.FulfillmentOutboundV2020.SubmitFulfillmentOrderStatusUpdateResponse
        >
    {
        try await self.contract.fulfillmentOrders.status.submit(
            sellerFulfillmentOrderId: self.sellerFulfillmentOrderId,
            AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Status.Request.Submit(fulfillmentOrderStatus: fulfillmentOrderStatus)
        )
    }
}
