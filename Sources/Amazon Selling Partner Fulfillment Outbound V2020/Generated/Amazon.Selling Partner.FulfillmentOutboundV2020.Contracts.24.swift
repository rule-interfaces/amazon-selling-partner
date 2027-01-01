public import Amazon_Selling_Partner_Fulfillment_Outbound_V2020_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.Path.FulfillmentOrder {
    public struct Cancel: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API
        package let sellerFulfillmentOrderId: String
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.Path.FulfillmentOrder {
    public var cancel: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Path.FulfillmentOrder.Cancel { .init(contract: contract, sellerFulfillmentOrderId: sellerFulfillmentOrderId) }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.Path.FulfillmentOrder.Cancel {
    public func callAsFunction() async throws(Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure) -> Amazon.`Selling Partner`.FulfillmentOutboundV2020.CancelFulfillmentOrderResponse {
        try await self.contract.fulfillmentOrders.cancel(sellerFulfillmentOrderId: self.sellerFulfillmentOrderId).body
    }

    public func reply() async throws(Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Cancel.Reply.CallAsFunctionHeaders,
            Amazon.`Selling Partner`.FulfillmentOutboundV2020.CancelFulfillmentOrderResponse
        >
    {
        try await self.contract.fulfillmentOrders.cancel(sellerFulfillmentOrderId: self.sellerFulfillmentOrderId)
    }
}
