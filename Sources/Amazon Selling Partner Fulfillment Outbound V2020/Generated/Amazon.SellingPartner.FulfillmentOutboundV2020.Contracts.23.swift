public import Amazon_Selling_Partner_Fulfillment_Outbound_V2020_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.FulfillmentOutboundV2020.Path.FulfillmentOrder {
    public struct Return: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API
        package let sellerFulfillmentOrderId: String
    }
}

extension Amazon.SellingPartner.FulfillmentOutboundV2020.Path.FulfillmentOrder {
    public var `return`: Amazon.SellingPartner.FulfillmentOutboundV2020.Path.FulfillmentOrder.Return { .init(contract: contract, sellerFulfillmentOrderId: sellerFulfillmentOrderId) }
}

extension Amazon.SellingPartner.FulfillmentOutboundV2020.Path.FulfillmentOrder.Return {
    public func callAsFunction(
        items: [Amazon.SellingPartner.FulfillmentOutboundV2020.CreateReturnItem]
    ) async throws(Amazon.SellingPartner.FulfillmentOutboundV2020.Failure) -> Amazon.SellingPartner.FulfillmentOutboundV2020.CreateFulfillmentReturnResponse {
        try await self.contract.fulfillmentOrders.`return`(
            sellerFulfillmentOrderId: self.sellerFulfillmentOrderId,
            AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Return.RequestValues.CallAsFunction(items: items)
        ).body
    }

    public func reply(
        items: [Amazon.SellingPartner.FulfillmentOutboundV2020.CreateReturnItem]
    ) async throws(Amazon.SellingPartner.FulfillmentOutboundV2020.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Return.Reply.CallAsFunctionHeaders,
            Amazon.SellingPartner.FulfillmentOutboundV2020.CreateFulfillmentReturnResponse
        >
    {
        try await self.contract.fulfillmentOrders.`return`(
            sellerFulfillmentOrderId: self.sellerFulfillmentOrderId,
            AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Return.RequestValues.CallAsFunction(items: items)
        )
    }
}
