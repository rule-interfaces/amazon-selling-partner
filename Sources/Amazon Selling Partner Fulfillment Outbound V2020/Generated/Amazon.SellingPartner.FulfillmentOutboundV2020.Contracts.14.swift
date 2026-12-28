public import Amazon_Selling_Partner_Fulfillment_Outbound_V2020_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.FulfillmentOutboundV2020.Path.FulfillmentOrders {
    public struct Preview: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API
    }
}

extension Amazon.SellingPartner.FulfillmentOutboundV2020.Path.FulfillmentOrders {
    public var preview: Amazon.SellingPartner.FulfillmentOutboundV2020.Path.FulfillmentOrders.Preview { .init(contract: contract) }
}

extension Amazon.SellingPartner.FulfillmentOutboundV2020.Path.FulfillmentOrders.Preview {
    public func get(
        address: Amazon.SellingPartner.FulfillmentOutboundV2020.Address,
        items: [Amazon.SellingPartner.FulfillmentOutboundV2020.GetFulfillmentPreviewItem],
        marketplaceId: String? = nil,
        shippingSpeedCategories: [AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Preview.Request.Get.ShippingSpeedCategories]? = nil,
        includeCodFulfillmentPreview: Bool? = nil,
        includeDeliveryWindows: Bool? = nil,
        featureConstraints: [Amazon.SellingPartner.FulfillmentOutboundV2020.FeatureSettings]? = nil
    ) async throws(Amazon.SellingPartner.FulfillmentOutboundV2020.Failure) -> Amazon.SellingPartner.FulfillmentOutboundV2020.GetFulfillmentPreviewResponse {
        try await self.contract.fulfillmentOrders.preview.get(
            AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Preview.Request.Get(
                address: address,
                items: items,
                marketplaceId: marketplaceId,
                shippingSpeedCategories: shippingSpeedCategories,
                includeCodFulfillmentPreview: includeCodFulfillmentPreview,
                includeDeliveryWindows: includeDeliveryWindows,
                featureConstraints: featureConstraints
            )
        ).body
    }

    public func getReply(
        address: Amazon.SellingPartner.FulfillmentOutboundV2020.Address,
        items: [Amazon.SellingPartner.FulfillmentOutboundV2020.GetFulfillmentPreviewItem],
        marketplaceId: String? = nil,
        shippingSpeedCategories: [AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Preview.Request.Get.ShippingSpeedCategories]? = nil,
        includeCodFulfillmentPreview: Bool? = nil,
        includeDeliveryWindows: Bool? = nil,
        featureConstraints: [Amazon.SellingPartner.FulfillmentOutboundV2020.FeatureSettings]? = nil
    ) async throws(Amazon.SellingPartner.FulfillmentOutboundV2020.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Preview.Reply.GetHeaders,
            Amazon.SellingPartner.FulfillmentOutboundV2020.GetFulfillmentPreviewResponse
        >
    {
        try await self.contract.fulfillmentOrders.preview.get(
            AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Preview.Request.Get(
                address: address,
                items: items,
                marketplaceId: marketplaceId,
                shippingSpeedCategories: shippingSpeedCategories,
                includeCodFulfillmentPreview: includeCodFulfillmentPreview,
                includeDeliveryWindows: includeDeliveryWindows,
                featureConstraints: featureConstraints
            )
        )
    }
}
