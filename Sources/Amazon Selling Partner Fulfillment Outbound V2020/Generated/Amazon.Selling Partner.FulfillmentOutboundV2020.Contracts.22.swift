public import Amazon_Selling_Partner_Fulfillment_Outbound_V2020_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.Path {
    public struct FulfillmentOrder: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API
        package let sellerFulfillmentOrderId: String
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.Path {
    public func fulfillmentOrder(_ sellerFulfillmentOrderId: String) -> Amazon.`Selling Partner`.FulfillmentOutboundV2020.Path.FulfillmentOrder {
        .init(contract: contract, sellerFulfillmentOrderId: sellerFulfillmentOrderId)
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.Path.FulfillmentOrder {
    public func get() async throws(Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure) -> Amazon.`Selling Partner`.FulfillmentOutboundV2020.GetFulfillmentOrderResponse {
        try await self.contract.fulfillmentOrders.get(sellerFulfillmentOrderId: self.sellerFulfillmentOrderId).body
    }

    public func update(
        marketplaceId: String? = nil,
        displayableOrderId: String? = nil,
        displayableOrderDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        displayableOrderComment: String? = nil,
        shippingSpeedCategory: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Update.ShippingSpeedCategory? = nil,
        destinationAddress: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Address? = nil,
        fulfillmentAction: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Update.FulfillmentAction? = nil,
        fulfillmentPolicy: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Update.FulfillmentPolicy? = nil,
        shipFromCountryCode: String? = nil,
        notificationEmails: [String]? = nil,
        featureConstraints: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.FeatureSettings]? = nil,
        items: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.UpdateFulfillmentOrderItem]? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure) -> Amazon.`Selling Partner`.FulfillmentOutboundV2020.UpdateFulfillmentOrderResponse {
        try await self.contract.fulfillmentOrders.update(
            sellerFulfillmentOrderId: self.sellerFulfillmentOrderId,
            AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Update(
                marketplaceId: marketplaceId,
                displayableOrderId: displayableOrderId,
                displayableOrderDate: displayableOrderDate,
                displayableOrderComment: displayableOrderComment,
                shippingSpeedCategory: shippingSpeedCategory,
                destinationAddress: destinationAddress,
                fulfillmentAction: fulfillmentAction,
                fulfillmentPolicy: fulfillmentPolicy,
                shipFromCountryCode: shipFromCountryCode,
                notificationEmails: notificationEmails,
                featureConstraints: featureConstraints,
                items: items
            )
        ).body
    }

    public func getReply() async throws(Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Reply.GetHeaders,
            Amazon.`Selling Partner`.FulfillmentOutboundV2020.GetFulfillmentOrderResponse
        >
    {
        try await self.contract.fulfillmentOrders.get(sellerFulfillmentOrderId: self.sellerFulfillmentOrderId)
    }

    public func updateReply(
        marketplaceId: String? = nil,
        displayableOrderId: String? = nil,
        displayableOrderDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        displayableOrderComment: String? = nil,
        shippingSpeedCategory: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Update.ShippingSpeedCategory? = nil,
        destinationAddress: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Address? = nil,
        fulfillmentAction: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Update.FulfillmentAction? = nil,
        fulfillmentPolicy: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Update.FulfillmentPolicy? = nil,
        shipFromCountryCode: String? = nil,
        notificationEmails: [String]? = nil,
        featureConstraints: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.FeatureSettings]? = nil,
        items: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.UpdateFulfillmentOrderItem]? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Reply.UpdateHeaders,
            Amazon.`Selling Partner`.FulfillmentOutboundV2020.UpdateFulfillmentOrderResponse
        >
    {
        try await self.contract.fulfillmentOrders.update(
            sellerFulfillmentOrderId: self.sellerFulfillmentOrderId,
            AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Update(
                marketplaceId: marketplaceId,
                displayableOrderId: displayableOrderId,
                displayableOrderDate: displayableOrderDate,
                displayableOrderComment: displayableOrderComment,
                shippingSpeedCategory: shippingSpeedCategory,
                destinationAddress: destinationAddress,
                fulfillmentAction: fulfillmentAction,
                fulfillmentPolicy: fulfillmentPolicy,
                shipFromCountryCode: shipFromCountryCode,
                notificationEmails: notificationEmails,
                featureConstraints: featureConstraints,
                items: items
            )
        )
    }
}
